import type * as gRuntime from "@bjornpagen/grizzle/runtime"
import { drawn, explore } from "@bjornpagen/testing/explore"
import { required } from "@bjornpagen/testing/features"
import { element, type Gen, int } from "@bjornpagen/testing/gen"
import { notesOnly } from "@bjornpagen/testing/sense"
import { boundedShrink } from "@bjornpagen/testing/shrink"
import { searched } from "@bjornpagen/testing/vitest"
import { assert, it } from "@effect/vitest"
import {
	Array as Arr,
	Clock,
	Duration,
	Effect,
	Equivalence,
	Exit,
	Fiber,
	Formatter,
	Option,
	Random,
	Ref
} from "effect"
import { TestClock } from "effect/testing"
import { callsWithin, settled } from "#runtime/settled.ts"
import { caseHangMillis } from "#test/support/suites.ts"

/**
 * Many calls settled under one deadline each (runtime/settled.ts callsWithin, settled), started together while a
 * migration runs: refused `stale` `migrating` until it commits, each goes again on the same pool, its waits drawn at
 * random up to as long again as it has waited, and ends by its deadline: with its value once the migration to its
 * snapshot commits, at once with `stale` `migrated` once a migration to another snapshot commits, and with the
 * `migrating` refusal only where its deadline leaves no room for another attempt; never a defect, never `timedOut`.
 *
 * The pool is a model of grizzle's: an attempt started at or past its deadline is refused `unavailable` (`timedOut`)
 * before any session is had, and every other attempt takes its round trip and meets the ledger's head as it stands at
 * the round trip's end. Time is a TestClock the case moves.
 *
 * Oracle (specification): an attempt that meets the committed migration ends its call with what it met, and no
 * attempt follows it; every attempt ends by its call's deadline; two attempts of a call start at least two round trips
 * apart, its round trip and the least wait; a migration that commits two round trips before a call's deadline lets it
 * meet the commit; and calls started together do not all go again in lockstep. Mutants it kills: `migrating:
 * Option.none()` (a running migration ends the call at once, as it fenced the turn), `migrated:
 * Option.some(asLongAgain)` (a completed migration to another snapshot is waited on), a wait not cut at the room the
 * deadline leaves (`maximum: Infinity`), a wait drawn from zero (`Random.nextBetween(0, …)`, a spin), and a wait with
 * no jitter (each call waiting the longest, every call back at the pool in the same instant).
 */

type Feature =
	| "passed once committed"
	| "ended at once on another snapshot"
	| "ended with no room for another attempt"
	| "many calls"

/** What the migration commits: this deployment's snapshot, which serves it, or another one. */
type Commits = "ours" | "another"

interface Crossing {
	/** How many calls start together. */
	readonly calls: number
	/** One attempt's round trip, in milliseconds. */
	readonly roundTrip: number
	/** When the migration commits, in milliseconds after the calls start. */
	readonly commitsAt: number
	/** Each call's deadline, in milliseconds after it starts. */
	readonly deadline: number
	readonly commits: Commits
	/** The seed of the calls' random waits. */
	readonly seed: number
}

const crossings: Gen<Crossing> = (source) => {
	const roundTrip = source.draw(int(1, 50))
	return {
		calls: source.draw(int(1, 64)),
		roundTrip,
		commitsAt: source.draw(int(0, 600_000)),
		deadline: source.draw(int(roundTrip, 800_000)),
		commits: source.draw(element<Commits>(["ours", "another"])),
		seed: source.draw(int(0, 2_147_483_647))
	}
}

const refusal = <K extends "stale" | "unavailable">(
	error: Extract<gRuntime.CallError, { readonly _tag: K }>
): gRuntime.CallError => error

const migrating = refusal<"stale">({
	_tag: "stale",
	retry: "never",
	message: "a grizzle migration of this schema is running or stopped part-way",
	reason: { _tag: "migrating" }
})

const migrated = refusal<"stale">({
	_tag: "stale",
	retry: "never",
	message: "the latest grizzle migration of this schema is not the snapshot of this Db",
	reason: { _tag: "migrated" }
})

const timedOut = refusal<"unavailable">({
	_tag: "unavailable",
	retry: "safe",
	message: "the call's deadline passed before a session was had",
	reason: { _tag: "timedOut" }
})

/**
 * Whether calls started together must draw a wait apart: each call's second attempt starts two round trips in and is
 * refused while the migration runs past its third, and its next wait is drawn from one round trip up to two, a range
 * the deadline leaves room for past its fifth, so where many calls start together their third attempts differ.
 */
const drawsApart = (crossing: Crossing): boolean =>
	crossing.calls > 1 &&
	crossing.commitsAt > 3 * crossing.roundTrip &&
	crossing.deadline > 5 * crossing.roundTrip

/** What one call's attempts did: each one's start, and how many followed the one that met the commit. */
interface Attempts {
	readonly starts: ReadonlyArray<number>
	readonly afterMeeting: number
}

it.effect(
	"calls refused by a running migration pass on the same pool once it commits, spread apart, by their deadlines",
	(ctx) =>
		searched(
			ctx,
			explore(
				{
					suite: "settled past a migration",
					oracle: {
						kind: "specification",
						name: "what the committed migration's head answers, each call's deadline and round trips, and no lockstep"
					},
					draw: drawn(crossings),
					literal: Formatter.format,
					coverage: required<Feature>(
						[
							"passed once committed",
							"ended at once on another snapshot",
							"ended with no room for another attempt",
							"many calls"
						],
						{ cases: 120, sense: notesOnly }
					),
					kept: [],
					floor: 60,
					shrink: boundedShrink(40),
					steerEvery: 16,
					caseHang: caseHangMillis
				},
				(crossing, c) =>
					Effect.scoped(
						Effect.gen(function* () {
							const clock = yield* TestClock.make()
							const call = (index: number) =>
								Effect.gen(function* () {
									const attempts = yield* Ref.make<Attempts>({ starts: [], afterMeeting: 0 })
									const met = yield* Ref.make(false)
									const attempt: Effect.Effect<number, gRuntime.CallError> = Effect.gen(
										function* () {
											const start = yield* clock.currentTimeMillis
											const meeting = yield* Ref.get(met)
											yield* Ref.update(attempts, (a) => ({
												starts: [...a.starts, start],
												afterMeeting: a.afterMeeting + (meeting ? 1 : 0)
											}))
											if (start >= crossing.deadline) {
												return yield* Effect.fail(timedOut)
											}
											yield* clock.sleep(Duration.millis(crossing.roundTrip))
											const at = yield* clock.currentTimeMillis
											if (at < crossing.commitsAt) {
												return yield* Effect.fail(migrating)
											}
											yield* Ref.set(met, true)
											return crossing.commits === "ours" ? at : yield* Effect.fail(migrated)
										}
									)
									const exit = yield* settled(attempt).pipe(
										callsWithin(Duration.millis(crossing.deadline)),
										Effect.exit,
										Random.withSeed(crossing.seed + index)
									)
									const ended = yield* clock.currentTimeMillis
									const made = yield* Ref.get(attempts)
									return { exit, ended, made }
								})
							const fibers = yield* Effect.forEach(
								Array.from({ length: crossing.calls }, (_, index) => index),
								(index) =>
									call(index).pipe(Effect.provideService(Clock.Clock, clock), Effect.forkChild)
							)
							yield* clock.adjust(Duration.millis(2 * (crossing.deadline + crossing.roundTrip)))
							const ends = yield* Fiber.joinAll(fibers)
							if (crossing.calls > 1) {
								c.note("many calls")
							}
							for (const { exit, ended, made } of ends) {
								assert.strictEqual(
									made.afterMeeting,
									0,
									"no attempt follows the one that met the commit"
								)
								assert.isAtMost(ended, crossing.deadline, "every call ends by its deadline")
								for (const [earlier, later] of Arr.zip(made.starts, Arr.drop(made.starts, 1))) {
									assert.isAtLeast(
										later - earlier,
										2 * crossing.roundTrip,
										"two attempts start a round trip and the least wait apart"
									)
								}
								if (Exit.isSuccess(exit)) {
									c.note("passed once committed")
									assert.strictEqual(crossing.commits, "ours", "only its own snapshot serves it")
									assert.isAtLeast(
										exit.value,
										crossing.commitsAt,
										"it passes once the migration commits"
									)
									continue
								}
								const error = Exit.findErrorOption(exit)
								assert.isTrue(Option.isSome(error), "it ends with a typed failure, never a defect")
								const failure = Option.getOrThrow(error)
								if (failure._tag !== "stale") {
									assert.fail(
										`no attempt starts past its deadline, and this one ended ${failure._tag}`
									)
								}
								if (failure.reason._tag === "migrated") {
									c.note("ended at once on another snapshot")
									assert.strictEqual(
										crossing.commits,
										"another",
										"only another snapshot ends it so"
									)
									continue
								}
								c.note("ended with no room for another attempt")
								assert.strictEqual(failure.reason._tag, "migrating", "it ends with what it met")
								assert.isAbove(
									crossing.commitsAt + 2 * crossing.roundTrip,
									crossing.deadline,
									"a migration that commits two round trips before its deadline lets it meet the commit"
								)
							}
							const sequences = Arr.map(ends, ({ made }) => made.starts)
							if (drawsApart(crossing)) {
								assert.isAbove(
									Arr.dedupeWith(sequences, Arr.makeEquivalence(Equivalence.Number)).length,
									1,
									"calls started together do not go again in lockstep"
								)
							}
						})
					)
			)
		)
)
