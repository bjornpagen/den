import { ledgersIn, promote } from "@bjornpagen/den/runtime/turn"
import { DeploymentId, EnvironmentName, Host } from "@bjornpagen/den/transport"
import { assert } from "@bjornpagen/testing/assert"
import type { Reached } from "@bjornpagen/testing/features"
import { array, type Gen, int } from "@bjornpagen/testing/gen"
import { interleave, type Interleaving } from "@bjornpagen/testing/interleave"
import { type Case, property } from "@bjornpagen/testing/property"
import { Array as Arr, Duration, Effect, Option, Ref } from "effect"
import { TestClock } from "effect/testing"
import { openLedgers, sliceCase } from "#integration/support/slice.ts"

/**
 * A deployment serves its environment from its first promotion until a newer deployment's first promotion, and never
 * again: Vercel moves an environment's domains before it points the crons at the new deployment, so an old deployment's
 * late cron tick, which promotes it as every tick does, lands after the new one's (R54). A promotion of a deployment the
 * environment already holds is refused on the key of its row (`<P>Served`, by environment and deployment) and changes
 * nothing, so the late tick is a no-op and the new deployment's turns are never ended `replaced` by the old one.
 *
 * Oracle (specification): after each tick, every flow's environment serves the deployment whose first tick was the
 * latest, and every tick succeeds; in a schedule of a late tick of the old deployment, the new deployment's tick, a
 * repeated run of it (Vercel's own "plan for a missed or repeated run") and a turn on it, each in flight beside the
 * others, the new deployment's turn after its tick finds it serving, and so does the environment at the end.
 */

/** An environment none of the slice's other suites promotes in, so its first promotion is the case's. */
const environment = EnvironmentName.make("promotion")

/** The deployment of a tick, by the order Vercel created it in. */
const hostOf = (deployment: number) => ({
	environment,
	deployment: DeploymentId.make(`dpl_${deployment}`)
})

/** The period of Vercel Cron's ticks, which a case's clock moves by between two of them. */
const cronPeriod = Duration.minutes(1)

type Feature =
	| "several deployments"
	| "a late tick on a replaced deployment"
	| "a tick on the serving deployment"

/** Each tick's deployment: one of four, in the order of their first ticks. */
const ticks: Gen<ReadonlyArray<number>> = array(int(0, 3), { min: 1, max: 8 })

/**
 * Serves the newest deployment's first promotion whatever older deployments' ticks come after it.
 *
 * Budget: provisional, eight ticks of four deployments, each situation reached by eight cases and eight steered.
 */
export const anEnvironmentServesItsNewestPromotedDeploymentWhateverLateTicksFollow =
	property.explore(ticks, {
		needs: { slice: sliceCase },
		situations: [
			"several deployments",
			"a late tick on a replaced deployment",
			"a tick on the serving deployment"
		] satisfies ReadonlyArray<Reached<Feature>>,
		check:
			({ slice }, c: Case<Feature>) =>
			(drawn) =>
				Effect.flatMap(slice, (services) =>
					Effect.provideContext(
						Effect.gen(function* () {
							const { ledgers } = yield* openLedgers
							const newest = yield* Ref.make(Option.none<number>())
							const seen = yield* Ref.make<ReadonlyArray<number>>([])
							yield* Effect.forEach(
								drawn,
								(deployment) =>
									Effect.gen(function* () {
										yield* TestClock.adjust(cronPeriod)
										const before = yield* Ref.get(seen)
										if (Arr.contains(before, deployment)) {
											const serving = yield* Ref.get(newest)
											c.note(
												Option.contains(serving, deployment)
													? "a tick on the serving deployment"
													: "a late tick on a replaced deployment"
											)
										} else {
											yield* Ref.set(seen, [...before, deployment])
											yield* Ref.set(newest, Option.some(deployment))
										}
										yield* Effect.provideService(promote(ledgers), Host, hostOf(deployment))
										const latest = yield* Ref.get(newest)
										const expected = Option.map(latest, (n): string => hostOf(n).deployment)
										const readings = yield* Effect.forEach(ledgersIn(ledgers), (ledger) =>
											Effect.map(ledger.reading(environment), (reading) => reading.serving)
										)
										assert.deepEqual(
											readings,
											Arr.map(readings, () => expected),
											"every flow's environment serves the deployment whose first tick was the latest"
										)
									}),
								{ discard: true }
							)
							if ((yield* Ref.get(seen)).length > 1) {
								c.note("several deployments")
							}
						}),
						services
					)
				),
		oracle: {
			kind: "specification",
			name: "an environment serves the deployment whose first promotion was the latest; every tick succeeds"
		},
		budget: { runs: 8, steered: 8 },
		kept: [],
		kills: [
			{
				file: "packages/den/src/runtime/turn.ts",
				original: '(law.kind === "primaryKey" && law.relation ===',
				replacement: '(law.kind === "check" && law.relation ===',
				why: "A promotion of a deployment the environment already holds fails: an old deployment's late cron tick, and the serving deployment's every tick after its first, fail their census route instead of changing nothing."
			}
		]
	})

type Session = "old" | "new" | "again"
type Move = "tick" | "turn"
type Outcome = "ticked" | "served new" | "served another"

type Raced = "the late tick after the new one's" | "the late tick before the new one's"

/** A race's sessions: the old deployment's late ticks, and the new deployment's turns after its tick. */
interface Race {
	readonly lateTicks: number
	readonly turns: number
}

const schedules: Gen<Race> = (source) => ({
	lateTicks: source.draw(int(1, 2)),
	turns: source.draw(int(1, 2))
})

/**
 * The flap race of a promotion (R54), in a drawn schedule: the old deployment serves; Vercel moves the domains and then
 * the crons, so the old deployment's late ticks, the new deployment's tick, a repeated run of it and its turns run in
 * flight beside each other. Each of the new deployment's turns after its tick finds it serving, and so does the
 * environment at the end, whichever order the database commits them in.
 *
 * Budget: provisional, one or two late ticks and one or two turns, each situation reached by eight cases and eight
 * steered.
 */
export const aLateTickOnTheOldDeploymentNeverTakesTheEnvironmentBack = property.explore(schedules, {
	needs: { slice: sliceCase },
	situations: [
		"the late tick after the new one's",
		"the late tick before the new one's"
	] satisfies ReadonlyArray<Reached<Raced>>,
	check:
		({ slice }, c: Case<Raced>) =>
		(race) =>
			Effect.flatMap(slice, (services) =>
				Effect.provideContext(
					Effect.gen(function* () {
						const { chain, ledgers } = yield* openLedgers
						const old = hostOf(0)
						const fresh = hostOf(1)
						yield* Effect.provideService(promote(ledgers), Host, old)
						yield* TestClock.adjust(cronPeriod)
						const servedNew = Effect.map(chain.ledger.reading(environment), (reading) =>
							Option.contains(reading.serving, fresh.deployment)
						)
						const run = (session: Session, move: Move): Effect.Effect<Outcome> =>
							(move === "turn"
								? Effect.map(servedNew, (isNew): Outcome =>
										isNew ? "served new" : "served another"
									)
								: Effect.as(
										Effect.provideService(promote(ledgers), Host, session === "old" ? old : fresh),
										"ticked" as const
									)
							).pipe(Effect.orDie)
						const judge = (record: Interleaving<Session, Move, Outcome, never, never, never>) =>
							Effect.sync(() => {
								/** When a session's tick ended, in the run's order of endings. */
								const tickEnded = (session: Session) =>
									Option.flatMap(
										Arr.findFirst(record.order, (r) => r.session === session && r.move === "tick"),
										(r) => r.ended
									)
								const late = tickEnded("old")
								const first = tickEnded("new")
								if (Option.isSome(late) && Option.isSome(first)) {
									c.note(
										late.value > first.value
											? "the late tick after the new one's"
											: "the late tick before the new one's"
									)
								}
								const turns = Arr.flatMap(record.order, (r) =>
									Option.toArray(
										Option.flatMap(r.result, (result) =>
											result.ended.kind === "ended" && r.session === "new"
												? Option.some(result.ended.outcome)
												: Option.none()
										)
									)
								)
								assert.ok(
									!Arr.contains(turns, "served another"),
									"the new deployment's turn after its tick finds the environment serving it"
								)
							})
						yield* interleave(
							{
								reset: Effect.void,
								run,
								waitOf: () => Effect.never,
								quiesce: () => Effect.void,
								outcome: (_move, ended) => ({
									key: ended.kind === "ended" ? ended.outcome : "cancelled",
									session: "continues"
								}),
								release: () => Effect.void,
								commute: () => false,
								onWait: () => "wait",
								read: () => Effect.die("the race reads no final state")
							},
							{
								sessions: {
									old: {
										moves: [
											"tick",
											...Array.from({ length: race.lateTicks - 1 }, (): Move => "tick")
										],
										after: Option.none()
									},
									new: {
										moves: ["tick", ...Array.from({ length: race.turns }, (): Move => "turn")],
										after: Option.none()
									},
									again: { moves: ["tick"], after: Option.none() }
								},
								exclusive: [],
								state: Option.none()
							},
							{ kind: "drawn", nature: c },
							judge
						)
						const atTheEnd = yield* servedNew
						assert.ok(atTheEnd, "the environment serves the new deployment at the end")
					}),
					services
				)
			),
	oracle: {
		kind: "postgresql",
		name: "the deployment the environment serves, read after a drawn schedule of a late tick, the new tick, its repeated run and a turn"
	},
	budget: { runs: 8, steered: 8 },
	kept: [],
	kills: [
		{
			file: "packages/den/src/runtime/turn.ts",
			original: '(law.kind === "primaryKey" && law.relation ===',
			replacement: '(law.kind === "check" && law.relation ===',
			why: "The old deployment's late tick fails where it should change nothing, and the new deployment's repeated run fails behind its first."
		}
	]
})
