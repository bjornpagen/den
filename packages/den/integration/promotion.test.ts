import type { Ledger } from "@bjornpagen/den/runtime/ledger"
import { type Ledgers, ledgersIn, promoteIf } from "@bjornpagen/den/runtime/turn"
import { DeploymentId, EnvironmentName, Host } from "@bjornpagen/den/transport"
import { assert } from "@bjornpagen/testing/assert"
import type { Reached } from "@bjornpagen/testing/features"
import { array, finite, type Gen, int, oneOf } from "@bjornpagen/testing/gen"
import { type Case, property } from "@bjornpagen/testing/property"
import { Array as Arr, Deferred, Duration, Effect, Fiber, Option, Ref } from "effect"
import { TestClock } from "effect/testing"
import type { Faults } from "#integration/slice/flows.ts"
import type { Flow } from "#integration/slice/generated/roster.ts"
import { openLedgers, sliceCase } from "#integration/support/slice.ts"

/**
 * An environment serves the deployment the production alias names, from that deployment's first tick after the alias
 * moved to it, and never one the alias has left: Vercel tells a deployment nothing when the alias moves, and it moves
 * the domains before it points the crons at the new deployment, so an old deployment's late cron tick lands after the
 * alias left it (R54). A tick promotes its deployment only where the alias answers it (promoteIf over den-vercel's
 * alias probe, here the case's alias), and its promotion names the latest promotion it read before it asked, writing
 * only where that one is still the latest, so a promotion decided before another deployment's promotion landed writes
 * nothing. A rollback, the alias moved back to an old deployment, promotes that deployment at its next tick.
 *
 * Oracle (specification): after each event, every flow's environment serves the deployment of the latest tick whose
 * deployment the alias named when it ticked; in every order of a rollback's tick's three steps (its reading, its asking
 * of the alias, its write) among the rollback, the roll forward and the next deployment's tick, the environment ends
 * serving the deployment the alias names.
 */

/** An environment none of the slice's other suites promotes in, so its promotions are the case's. */
const environment = EnvironmentName.make("promotion")

/** A deployment of the case's environment, by the order Vercel created it in. */
const hostOf = (deployment: number) => ({
	environment,
	deployment: DeploymentId.make(`dpl_${deployment}`)
})

/** The period of Vercel Cron's ticks, which a case's clock moves by between two events. */
const cronPeriod = Duration.minutes(1)

/** A deployment's tick: promoted where the alias names it now. */
const tickOn = <R>(ledgers: Ledgers<R, Flow>, alias: Ref.Ref<number>, deployment: number) =>
	Effect.provideService(
		promoteIf(
			ledgers,
			Effect.map(Ref.get(alias), (named) => named === deployment)
		),
		Host,
		hostOf(deployment)
	)

/** What happens at the front door: the alias moved to a deployment, or a deployment's cron ticked. */
type Event =
	| { readonly kind: "move"; readonly to: number }
	| { readonly kind: "tick"; readonly on: number }

const deployment = int(0, 3)

const events: Gen<ReadonlyArray<Event>> = array(
	oneOf<Event>([
		(source) => ({ kind: "move", to: source.draw(deployment) }),
		(source) => ({ kind: "tick", on: source.draw(deployment) })
	]),
	{ min: 1, max: 10 }
)

type Feature =
	| "a late tick on a deployment the alias left"
	| "a tick on the deployment the alias names"
	| "a rollback promoted"

/** The deployment every flow's environment serves, read in each. */
const servedIn = <R>(ledgers: Ledgers<R, Flow>) =>
	Effect.forEach(ledgersIn(ledgers), (ledger) =>
		Effect.map(ledger.reading(environment), (reading) =>
			Option.map(reading.serving, (s) => s.deployment)
		)
	)

/**
 * Serves the deployment of the latest tick the alias answered, whatever late ticks and rollbacks come between.
 *
 * Budget: provisional, ten events over four deployments, each situation reached by eight cases and eight steered.
 */
export const anEnvironmentServesTheDeploymentTheAliasNamedAtItsTick = property.explore(events, {
	needs: { slice: sliceCase },
	situations: [
		"a late tick on a deployment the alias left",
		"a tick on the deployment the alias names",
		"a rollback promoted"
	] satisfies ReadonlyArray<Reached<Feature>>,
	check:
		({ slice }, c: Case<Feature>) =>
		(drawn) =>
			Effect.flatMap(slice, (services) =>
				Effect.provideContext(
					Effect.gen(function* () {
						const { ledgers } = yield* openLedgers
						const alias = yield* Ref.make(0)
						const served = yield* Ref.make(Option.none<number>())
						const everServed = yield* Ref.make<ReadonlyArray<number>>([])
						yield* Effect.forEach(
							drawn,
							(event) =>
								Effect.gen(function* () {
									yield* TestClock.adjust(cronPeriod)
									if (event.kind === "move") {
										yield* Ref.set(alias, event.to)
										return
									}
									const named = yield* Ref.get(alias)
									const before = yield* Ref.get(served)
									const ever = yield* Ref.get(everServed)
									if (named === event.on) {
										c.note("a tick on the deployment the alias names")
										if (!Option.contains(before, event.on) && Arr.contains(ever, event.on)) {
											c.note("a rollback promoted")
										}
										yield* Ref.set(served, Option.some(event.on))
										yield* Ref.set(everServed, Arr.append(ever, event.on))
									} else {
										c.note("a late tick on a deployment the alias left")
									}
									yield* tickOn(ledgers, alias, event.on)
									const latest = yield* Ref.get(served)
									const expected = Option.map(latest, (n): string => hostOf(n).deployment)
									const readings = yield* servedIn(ledgers)
									assert.deepEqual(
										readings,
										Arr.map(readings, () => expected),
										"every flow's environment serves the latest tick's deployment the alias named"
									)
								}),
							{ discard: true }
						)
					}),
					services
				)
			),
	oracle: {
		kind: "specification",
		name: "an environment serves the deployment of the latest tick the alias answered"
	},
	budget: { floor: 2, steered: 8 },
	kept: [],
	kills: [
		{
			file: "packages/den/src/runtime/turn.ts",
			original: "\t\t\t\t\tif (yield* asked) {",
			replacement: "\t\t\t\t\tif (yield* Effect.as(asked, true)) {",
			why: "A tick promotes its deployment whatever the alias answers: an old deployment's late cron tick takes the environment back from the deployment the alias moved to, and every turn there ends replaced until its next tick."
		}
	]
})

/** A step of the rollback race: one of the rollback tick's three, or one of the world's. */
type Step = "read" | "ask" | "write" | "rollback" | "roll forward" | "next tick"

type Raced = "the write after the next tick's" | "the write before the next tick's"

/** One order of the race: the rollback tick's steps in their order, interleaved with the world's in theirs. */
const orders: Gen<ReadonlyArray<Step>> = (source) => {
	const tick: Array<Step> = ["read", "ask", "write"]
	const world: Array<Step> = ["rollback", "roll forward", "next tick"]
	const order: Array<Step> = []
	while (Arr.isArrayNonEmpty(tick) && Arr.isArrayNonEmpty(world)) {
		const from = source.draw(int(0, 1)) === 0 ? tick : world
		order.push(Arr.headNonEmpty(from))
		from.shift()
	}
	return Arr.appendAll(Arr.appendAll(order, tick), world)
}

/** The rollback tick's own steps, each of which waits for its turn in the race. */
type Gated = "read" | "ask" | "write"

/**
 * A rollback's tick, raced in every order of its steps: deployment 1 serves; the alias moves back to deployment 0 (a
 * rollback), whose tick reads the environment, asks the alias, and writes its promotion, while the alias moves on to
 * deployment 2 and deployment 2's tick runs. The environment ends serving deployment 2, the one the alias names, in
 * every order: where the rollback's tick asked before the alias moved on and wrote after deployment 2's promotion, its
 * promotion names a latest promotion that is no longer the latest and writes nothing.
 *
 * Box: every order of the rollback tick's three steps among the rollback, the roll forward and deployment 2's tick.
 */
export const aTickDecidedBeforeAnotherPromotionLandedWritesNothing = property.exhaust(
	finite(orders),
	{
		box: "every order of a rollback tick's read, ask and write among the rollback, the alias moving on and the next deployment's tick",
		needs: { slice: sliceCase },
		situations: [
			"the write after the next tick's",
			"the write before the next tick's"
		] satisfies ReadonlyArray<Reached<Raced>>,
		check:
			({ slice }, c: Case<Raced>) =>
			(order) =>
				Effect.flatMap(slice, (services) =>
					Effect.provideContext(
						Effect.gen(function* () {
							const { chain, ledgers } = yield* openLedgers
							const only = (ledger: Ledger<Faults, "Chain">): Ledgers<Faults, Flow> => ({
								roster: ["Chain"],
								of: { ...ledgers.of, Chain: ledger }
							})
							const alias = yield* Ref.make(1)
							yield* tickOn(only(chain.ledger), alias, 1)
							yield* TestClock.adjust(cronPeriod)
							const opened = new Map<Gated, Deferred.Deferred<void>>()
							const done = new Map<Gated, Deferred.Deferred<void>>()
							for (const step of ["read", "ask", "write"] as const) {
								const open = yield* Deferred.make<void>()
								const ran = yield* Deferred.make<void>()
								opened.set(step, open)
								done.set(step, ran)
							}
							const latch = (step: Gated, map: Map<Gated, Deferred.Deferred<void>>) =>
								Option.getOrThrow(Option.fromNullishOr(map.get(step)))
							/** A step of the rollback's tick, run once the race opens it, then marked done. */
							const gated = <A, E>(step: Gated, effect: Effect.Effect<A, E>) =>
								Effect.andThen(
									Deferred.await(latch(step, opened)),
									Effect.ensuring(effect, Deferred.succeed(latch(step, done), undefined))
								)
							const rollback = only({
								...chain.ledger,
								reading: (at) => gated("read", chain.ledger.reading(at)),
								promote: (host, over) => gated("write", chain.ledger.promote(host, over))
							})
							const finished = yield* Deferred.make<void>()
							const tick = yield* Effect.forkChild(
								Effect.provideService(
									promoteIf(
										rollback,
										gated(
											"ask",
											Effect.map(Ref.get(alias), (named) => named === 0)
										)
									),
									Host,
									hostOf(0)
								).pipe(Effect.ensuring(Deferred.succeed(finished, undefined)))
							)
							/** Opens a step of the rollback's tick and waits until it ran, or the tick ended without it. */
							const turn = (step: Gated) =>
								Effect.andThen(
									Deferred.succeed(latch(step, opened), undefined),
									Effect.raceFirst(Deferred.await(latch(step, done)), Deferred.await(finished))
								)
							yield* Effect.forEach(
								order,
								(step) => {
									switch (step) {
										case "read":
										case "ask":
										case "write":
											return turn(step)
										case "rollback":
											return Ref.set(alias, 0)
										case "roll forward":
											return Ref.set(alias, 2)
										case "next tick":
											return Effect.andThen(
												TestClock.adjust(cronPeriod),
												tickOn(only(chain.ledger), alias, 2)
											)
									}
								},
								{ discard: true }
							)
							yield* Fiber.join(tick)
							c.note(
								order.indexOf("write") > order.indexOf("next tick")
									? "the write after the next tick's"
									: "the write before the next tick's"
							)
							const reading = yield* chain.ledger.reading(environment)
							assert.deepEqual(
								Option.map(reading.serving, (s) => s.deployment),
								Option.some(hostOf(2).deployment),
								"the environment ends serving the deployment the alias names"
							)
						}),
						services
					)
				),
		oracle: {
			kind: "postgresql",
			name: "the deployment the environment serves after every order of a rollback's tick among the alias moving on"
		},
		kept: [],
		kills: [
			{
				file: "packages/den/integration/slice/generated/chain.programs.ts",
				original: '.where(r.eq(latest, r.param("after", ChainServed.fields.at)))',
				replacement: '.where(r.ge(latest, r.param("after", ChainServed.fields.at)))',
				why: "A promotion writes over a promotion that came after the reading it decided on: the rollback's tick, which asked the alias before it moved on, takes the environment back from deployment 2, which the alias names, until deployment 2's next tick."
			}
		]
	}
)
