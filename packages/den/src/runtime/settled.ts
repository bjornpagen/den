import * as gRuntime from "@bjornpagen/grizzle/runtime"
import {
	Cause,
	Clock,
	Context,
	Duration,
	Effect,
	Number as Num,
	Option,
	Random,
	Schedule
} from "effect"

/**
 * A call to an answer that is not a refusal a later attempt of it can pass: den runs a grizzle call again past each
 * such refusal, and grizzle never runs a call again by itself: den is the one place anything goes again (Bjorn,
 * 2026-11-21). A step goes again by its kind's `retry` and `waits`, and a call of the ledger port, or an app's call to
 * its own served programs, goes again here.
 */

/** A transient refusal: a CallError that changed nothing, which a call settled runs again past at once. */
type Transient = Extract<gRuntime.CallError, { readonly _tag: "transient" }>

/**
 * Every failure a call ends with but a transient refusal: what a call settled ends with, and so what every call of the
 * ledger port fails with. A stale refusal it ends with names a cause no later attempt passes (staleOutcomes), or a
 * migration still running where the call's deadline left no room for another attempt (paced).
 */
export type Settled = Exclude<gRuntime.CallError, Transient>

/**
 * The longest a call waits before it goes again past a stale refusal, given how long it has gone again so far: as long
 * again as it has already waited since its first such refusal. No count of attempts or length of wait is defensible,
 * since a migration runs as long as its schema's data takes, and doubling the wait keeps both costs bounded by the
 * wait itself: the attempts grow with the logarithm of the whole wait over one refused attempt's round trip, and the
 * call passes no later than as long again after the migration commits as it had waited when it last went again.
 */
type Pause = (waited: Duration.Duration) => Duration.Duration

const asLongAgain: Pause = (waited) => waited

/**
 * The shortest wait between two attempts of a call, where its attempt's own round trip reads as none: the least time
 * Effect's clock can tell, whose live readings are whole milliseconds, so no call goes again without time passing.
 *
 * @limitKind derived
 * @owner den's settled calls (packages/den/src/runtime/settled.ts)
 * @unit milliseconds
 * @scope one wait between two attempts of a call settled, at its shortest
 * @derivation the smallest nonzero difference of two readings of a clock that reads whole milliseconds
 * @from Effect's live Clock.currentTimeMillis, which reads Date.now, a count of whole milliseconds
 */
const clockResolutionMillis = 1

/**
 * The instant, in milliseconds of Effect's clock, by which every call an Effect runs ends: the deadline callsWithin
 * gives grizzle's CallDeadline, which no paced wait outlasts. None where den gave the calls no deadline of its own: a
 * call then ends at once with a refusal it would otherwise wait past, since no wait can be sized to a deadline it does
 * not know.
 */
const CallsEnd = Context.Reference<Option.Option<number>>(
	"@bjornpagen/den/runtime/settled/CallsEnd",
	{
		defaultValue: Option.none
	}
)

/**
 * Every grizzle call `self` runs by one deadline, `budget` from now: grizzle's CallDeadline for each attempt, and the
 * same instant for the waits between a call's attempts (CallsEnd), so a call going again past a migration's refusal
 * waits only while another attempt could still end by the deadline.
 */
export const callsWithin =
	(budget: Duration.Duration) =>
	<A, E, R>(self: Effect.Effect<A, E, R>): Effect.Effect<A, E, Exclude<R, gRuntime.CallDeadline>> =>
		Effect.gen(function* () {
			const deadline = yield* gRuntime.Sla.parse(budget).pipe(Effect.fromResult, Effect.orDie)
			const now = yield* Clock.currentTimeMillis
			return yield* self.pipe(
				gRuntime.Deadline.provide(deadline),
				Effect.provideService(CallsEnd, Option.some(now + Duration.toMillis(budget)))
			)
		})

/**
 * What a stale refusal's cause makes of the call, for every cause grizzle names (gRuntime.StaleCause):
 *
 * - `migrating`: a migration is running or stopped part-way; the same pool serves this deployment's call once the
 *   migration to its snapshot commits, so the call goes again, paced (asLongAgain), by its caller's deadline.
 * - `migrated`: a migration to another snapshot completed; no attempt of this deployment can pass until the
 *   deployment changes, so the call ends with it at once.
 * - `wireOther`: the call's wire names another form of its member than the one served; no attempt passes until the
 *   client is built again, so the call ends with it at once.
 */
const staleOutcomes: {
	readonly [C in gRuntime.StaleCause]: Option.Option<Pause>
} = {
	migrating: Option.some(asLongAgain),
	migrated: Option.none(),
	wireOther: Option.none()
}

/** The pause before a call goes again past `error`, or none where it ends with it. */
const pauseOf = (error: gRuntime.CallError): Option.Option<Pause> =>
	error._tag === "stale" ? staleOutcomes[error.reason._tag] : Option.none()

/**
 * `call` run again past each refusal a later attempt can pass (pauseOf), and ended by its value or by any other
 * failure, which it fails with as it is.
 *
 * A transient refusal changed nothing, and it means another transaction's work committed first: SERIALIZABLE refused
 * the attempt (40001), a deadlock aborted it (40P01), or the statement met a concurrent transaction's committed change
 * (grizzle's TransientReason names which). PostgreSQL's serializable isolation raises 40001 only where a run of the
 * same transaction from the beginning does not meet the same conflict again ("The second time through, the transaction
 * will see the previously-committed change as part of its initial view of the database", PostgreSQL 19's Transaction
 * Isolation, Serializable Isolation Level), and a deadlock aborts one of its transactions so the other goes on, so each
 * attempt after the first starts past work that committed, and the system advances whatever the attempts number. No
 * count of attempts is defensible: any bound refuses a call that its next attempt completes. Nor is a delay: the
 * conflicting work has already committed, so the next attempt is due at once.
 *
 * A stale refusal goes again by its cause (staleOutcomes): one of a migration still running goes again on the same
 * pool, paced, since the migration to this deployment's snapshot commits while the deployment stands; one of a
 * completed migration to another snapshot, or of another wire form, ends the call at once.
 *
 * Every attempt runs by the one deadline its caller provides (grizzle's CallDeadline), so the attempts together end by
 * it: an attempt past it is refused `unavailable` (`timedOut`) before any session is had, which the call ends with. A
 * paced wait ends by the same deadline, where den gave it (callsWithin); where it did not, or where the deadline
 * leaves no room for another attempt, the call ends with the stale refusal (paced).
 *
 * The failure keeps the call's own kinds but `transient`, so a call that fails with fewer kinds than every CallError
 * keeps them; over every kind it is Settled.
 */
export const settled = <A, E extends gRuntime.CallError, R>(
	call: Effect.Effect<A, E, R>
): Effect.Effect<A, Exclude<E, Extract<E, Transient>>, R> =>
	Effect.retry(call, {
		while: (error: E): error is Extract<E, Transient> => error._tag === "transient"
	}).pipe(Effect.retry(paced<Exclude<E, Extract<E, Transient>>>()))

/** The longest wait `pause` gives a call that has gone again for `waited` milliseconds, in milliseconds. */
const longestOf = (pause: Pause, waited: number): number =>
	Duration.toMillis(pause(Duration.millis(waited)))

/**
 * The schedule a call goes again by past a refusal its pause names (pauseOf), within the deadline den gave it
 * (CallsEnd), and ends by on any other: each wait drawn at random, evenly, from the attempt's own round trip (`took`,
 * at least the clock's resolution) up to the smaller of its pause and what the deadline leaves once another attempt
 * as long as this one has run, so calls refused together spread their next attempts apart instead of meeting the pool
 * at once when the migration commits, none spins faster than its own round trips, and none waits past the moment its
 * next attempt could still end by the deadline. Where the deadline leaves no such room, the call ends with the
 * refusal. A call waits between attempts holding no session: each attempt leases its own and gives it back as it ends.
 */
const paced = <E extends gRuntime.CallError>() =>
	Schedule.fromStepWithMetadata(
		CallsEnd.pipe(
			Effect.zipWith(Clock.currentTimeMillis, (end, started) => {
				let begun = started
				return (step: Schedule.InputMetadata<E>) => {
					const took = Math.max(step.now - begun, clockResolutionMillis)
					return pauseOf(step.input).pipe(
						Option.zipWith(end, (pause, at) => ({ pause, room: at - step.now - took })),
						Option.filter(({ room }) => room >= took),
						Option.match({
							onNone: () => Cause.done(step.input),
							onSome: ({ pause, room }) =>
								Random.nextBetween(
									took,
									Num.clamp(longestOf(pause, step.elapsed), { minimum: took, maximum: room })
								).pipe(
									Effect.map((wait): [E, Duration.Duration] => {
										begun = step.now + wait
										return [step.input, Duration.millis(wait)]
									})
								)
						})
					)
				}
			})
		)
	)
