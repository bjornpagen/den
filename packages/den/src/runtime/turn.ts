import * as g from "@bjornpagen/grizzle"
import * as gRuntime from "@bjornpagen/grizzle/runtime"
import { Array as Arr, Cause, Duration, Effect, Exit, Option, Record } from "effect"
import type { Again, Resource, Use } from "#algebra/kinds.ts"
import { censusPeriodSeconds, goesAgain, seatedOf } from "#algebra/kinds.ts"
import { Later } from "#algebra/later.ts"
import { census } from "#runtime/census.ts"
import { eligible, isOpen, lapsedAttempt, opensAt, pausedBy, standing } from "#runtime/eligible.ts"
import {
	atOnce,
	type Delay,
	delayOf,
	finishStep,
	type Instant,
	instantOf
} from "#runtime/identity.ts"
import type {
	ClaimOf,
	ClaimRow,
	Committed,
	ExclusiveRow,
	FencedRow,
	Ledger,
	Ran,
	RetryRow,
	Rooted,
	RootView,
	ScopeKey,
	SeatAt,
	SpawnDue,
	Spawned,
	StepKey,
	StepRunner,
	Turn
} from "#runtime/ledger.ts"
import { parentOf } from "#runtime/ledger.ts"
import {
	contendedSeat,
	exclusiveOf,
	holdExclusive,
	queueHeadOf,
	releaseExclusive,
	seatsFor
} from "#runtime/seats.ts"
import { callsWithin, type Settled } from "#runtime/settled.ts"
import { AttemptNumber, Host, type Ring, Transport, type Wake } from "#transport.ts"

/**
 * How long a PostgreSQL server lets a client take to authenticate before it closes the connection, by default: no
 * connection attempt to a server at its default can usefully take longer.
 *
 * @limitKind published
 * @owner PostgreSQL 19, the authentication_timeout setting
 * @unit seconds
 * @scope one client's authentication on one connection, from its start until the server closes the connection
 * @constraint configurable default
 * @source https://www.postgresql.org/docs/19/runtime-config-connection.html
 * @quote Maximum amount of time allowed to complete client authentication. [...] The default is one minute (1m).
 * @verified 2026-11-16
 */
const authenticationTimeoutSeconds = 60

/**
 * How far a claim's lease outlasts its turn's deadline. After its deadline a holder's last acts are its commit and the
 * giving back of its seats, each a call whose session a server at its default lets take at most this long to
 * authenticate, so a lease this much past the deadline still holds while its holder can be committing. Seats are exact
 * while the clocks of two holders differ by less than this margin, which DBCLOCK removes by taking the database's
 * instant.
 *
 * @limitKind derived
 * @owner den's claim protocol (packages/den/src/runtime/turn.ts)
 * @unit milliseconds
 * @scope the interval from a turn's deadline to its claim's and its seats' `until`
 * @derivation the commit and the seats' give-back after the deadline each open a session, which the server closes once
 *   authentication_timeout passes
 * @from {@link authenticationTimeoutSeconds}
 */
const leaseMarginMillis = authenticationTimeoutSeconds * 1000

/**
 * The longest a Vercel function invocation lives, Fluid compute on the Pro and Enterprise plans: past it Vercel
 * terminates the invocation. Every unit of den's work fits one invocation (the proposal's ninth principle). Vercel's
 * longer durations are a beta, configured per function, which den does not take.
 *
 * @limitKind published
 * @owner Vercel Functions, Fluid compute, Pro and Enterprise plans
 * @unit seconds
 * @scope one function invocation, from its start until Vercel terminates it
 * @constraint hard quota
 * @source https://vercel.com/docs/functions/configuring-functions/duration
 * @quote The 800 second maximum is generally available for Pro and Enterprise teams.
 * @verified 2026-11-16
 */
export const functionLifetimeSeconds = 800

/**
 * The most milliseconds one invocation spends taking turns: its whole lifetime. A turn starts only while its deadline
 * and the lease margin still fit inside what is left of it.
 *
 * @limitKind derived
 * @owner den's runtime (packages/den/src/runtime/drive.ts)
 * @unit milliseconds
 * @scope one invocation's turns, from the instant it was woken
 * @derivation an invocation takes turns only while the platform keeps it alive
 * @from {@link functionLifetimeSeconds}
 */
export const invocationBudgetMillis = functionLifetimeSeconds * 1000

/**
 * The longest a claim's lease can be: a turn's deadline is what its invocation has left less the margin, so its lease
 * ends no later than the invocation that took it can live.
 *
 * @limitKind derived
 * @owner den's claim protocol (packages/den/src/runtime/turn.ts)
 * @unit milliseconds
 * @scope the interval from a claim's instant to its `until`, at its longest
 * @derivation deadline plus margin is at most the invocation's remaining budget, which is at most its whole budget
 * @from {@link invocationBudgetMillis}
 */
export const longestLeaseMillis = invocationBudgetMillis

/**
 * The longest span of a turn's work before its deadline: from its invocation's start to the deadline, which is the
 * invocation's end less the lease margin. No grizzle call a turn makes can still be awaited once this long has passed
 * since its invocation began, so a login that runs den's turns may take it as its SLA (PostgreSQL's transaction_timeout,
 * armed as each transaction starts): a transaction still running that long is one no turn is waiting on, and the server
 * ends it. It does not by itself keep a call inside its own turn's lease, since a call opened late in a turn has less of
 * the lease left than this: the call's own deadline (callsWithin, grizzle's CallDeadline) does that.
 *
 * @limitKind derived
 * @owner den's claim protocol (packages/den/src/runtime/turn.ts)
 * @unit milliseconds
 * @scope a turn's work, from its invocation's start to its deadline, at its longest
 * @derivation every turn's deadline is its invocation's end less leaseMarginMillis, and an invocation ends at most
 *   invocationBudgetMillis after it starts
 * @from {@link invocationBudgetMillis}, {@link leaseMarginMillis}
 */
export const turnBudgetMillis = invocationBudgetMillis - leaseMarginMillis

/**
 * The first instant after the longest lease at which its step may be claimed again: a lease holds through its `until`,
 * and the caller's clock reads whole milliseconds, so the next instant it can read is one millisecond later.
 *
 * @limitKind derived
 * @owner den's claim protocol
 * @unit milliseconds
 * @scope the interval from a claim's instant to the first instant the census rings its step's next attempt, at the
 *   longest
 * @derivation a claim stands while `until >= now`, and the clock's resolution is one millisecond, so one past the
 *   lease is the first instant it no longer stands
 * @from {@link longestLeaseMillis}
 */
export const reclaimableAfterMillis = longestLeaseMillis + 1

/**
 * The first rung of every retry ladder: one census period, the soonest the census rings a step again if the wake its
 * failed turn sent with a delay is lost.
 *
 * @limitKind derived
 * @owner den's retry ladder (packages/den/src/runtime/turn.ts)
 * @unit milliseconds
 * @scope the wait from a spent attempt's end to the next attempt's due instant, at the first rung
 * @derivation the census's period, so a lost delayed wake costs at most one more rung
 * @from {@link censusPeriodSeconds}
 */
export const backoffFirstMillis = censusPeriodSeconds * 1000

/**
 * The last rung of every retry ladder: the longest lease, so a step is never due again later than a dead holder's step
 * would be reclaimed.
 *
 * @limitKind derived
 * @owner den's retry ladder (packages/den/src/runtime/turn.ts)
 * @unit milliseconds
 * @scope the wait from a spent attempt's end to the next attempt's due instant, at its longest
 * @derivation rungs double from the first until they reach the longest lease, which a reclaim waits at most
 * @from {@link longestLeaseMillis}
 */
export const backoffLastMillis = longestLeaseMillis

/** A wake a turn rings on, and its delay: `invoke` names the turn as its cause. */
export interface Onward<F extends string> {
	readonly wake: Wake<F>
	readonly delay: Duration.Duration
}

/**
 * One turn, in three calls: the claim, a race at `(step, attempt)`, whose loser meets the winner's claim and goes no
 * further; the step's declared reads in one read-only call; and the commit, its result, the
 * rows its reads found, the body's writes and its spawns, in one call under the flow's app role. Before the claim the
 * turn takes a seat of each resource the step uses (the seat module), and after its last write it gives them back.
 *
 * Time is the database's: a turn judges its claim's lease, its due instant and its windows at a reading of the
 * database's instant (the ledger's `now`), stamps its claim's lease from the invocation's end in that clock and a
 * retry's due instant from a reading, and rings a timer with the duration between two readings.
 *
 * Endings come from grizzle's CallError, which a call meets once it is no longer `transient` (Settled): a write still
 * running again on transient refusals at the turn's deadline is a wait, recorded with no attempt spent; `unavailable`
 * and `transport`, which change nothing, spend an attempt, as every
 * other refusal of the call does; `refused` is `lost` when the law is a key another fact already holds, and `failed`
 * naming the law otherwise; `stale` and `credentialRefused` are the deployment's faults (Fault), on which this
 * deployment spends nothing, acknowledges its wake and exits. A stale refusal of a migration still running is no fault:
 * the call goes again on the same pool, paced, within its deadline (settled.ts staleOutcomes), and a turn meets it
 * only once that deadline leaves no room for another attempt, where it fences as on any stale refusal. A defect is no state of its own: the attempt ends spent, and its detail goes to the turn's span.
 */

/** Why a turn waits without spending an attempt. */
export type Wait =
	| "due"
	| "window"
	| "paused"
	| "seats"
	| "exclusive"
	| "precondition"
	| "unready"
	| "transient"
	| "later"
	| "awaiting"
	| "unread"

/**
 * How a turn ended, the proposal's endings: `done` with what it spawned; `admitted`, a root's start written; `skipped`,
 * a root not admitted because another live root of its kind holds its exclusivity seat, recorded as such; `failed`
 * by its typed error, a law that refused its commit, or its ladder's end; `retry`, an attempt spent and the next due at
 * an instant; `waiting`, no attempt spent, rung again at an instant or by the relay; `lost`, another fact already holds
 * its key; `fenced`, a call met the deployment's fault, named, on which it acknowledges its wake and exits;
 * `censused`, a period's census, with how many due wakes it rang.
 */
export type Ending<F extends string> =
	| { readonly kind: "done"; readonly wake: Wake<F>; readonly spawned: Spawned }
	| { readonly kind: "admitted"; readonly wake: Wake<F>; readonly spawned: Spawned }
	| { readonly kind: "skipped"; readonly wake: Wake<F>; readonly by: g.Sha256 }
	| {
			readonly kind: "failed"
			readonly wake: Wake<F>
			readonly why: "error" | "law" | "attempts" | "waits"
	  }
	| { readonly kind: "retry"; readonly wake: Wake<F>; readonly delay: Duration.Duration }
	| {
			readonly kind: "waiting"
			readonly wake: Wake<F>
			readonly why: Wait
			readonly until: Option.Option<Instant>
	  }
	| { readonly kind: "lost"; readonly wake: Wake<F> }
	| { readonly kind: "fenced"; readonly wake: Wake<F>; readonly fault: Fault }
	| { readonly kind: "censused"; readonly wake: Wake<F>; readonly rung: number }
	| { readonly kind: "unserved"; readonly wake: Wake<F> }
	| { readonly kind: "replaced"; readonly wake: Wake<F>; readonly by: string }

/**
 * The deployment's faults: `stale`, the database holds another snapshot than this deployment's, a migration to which
 * completed (`migrated`), or the call's wire names another form than the one served (`wireOther`); and
 * `credentialRefused`, the database does not let one of this deployment's logins in. A call that meets either changed
 * nothing, and no retry of it can succeed until the deployment changes, so a turn that meets one fences: it spends no
 * attempt, which would turn one misconfiguration into a run of failed steps, records a claimed attempt as fenced, waiting
 * on the deployment, where its own login still can (`ended`), rings nothing, and names the fault in its ending. A stale
 * deployment's record never lands, since its every call meets `stale`: its claim's lapse spends the attempt, as before.
 * A migration still running (`migrating`) is no fault while its call's deadline lasts: the same pool serves this
 * deployment once the migration to its snapshot commits, so its call goes again within its deadline (settled.ts
 * staleOutcomes, paced) and a turn meets the refusal only once the deadline leaves no room for another attempt.
 */
export type Fault = Extract<Settled, { readonly _tag: "stale" | "credentialRefused" }>

/** The deployment's fault `error` is, if it is one. */
const faultOf = (error: Settled): Option.Option<Fault> =>
	error._tag === "stale" || error._tag === "credentialRefused" ? Option.some(error) : Option.none()

/** The ending of a call's failure: fenced on the deployment's fault, `otherwise` on any other. */
const fencedOr = <F extends string>(
	error: Settled,
	wake: Wake<F>,
	otherwise: Ending<F>
): Ending<F> =>
	Option.match(faultOf(error), {
		onSome: (fault): Ending<F> => ({ kind: "fenced", wake, fault }),
		onNone: () => otherwise
	})

/** A turn's ending and the wakes it rings on. */
export interface Served<F extends string> {
	readonly ending: Ending<F>
	readonly onward: ReadonlyArray<Onward<F>>
}

const served = <F extends string>(ending: Ending<F>): Served<F> => ({ ending, onward: [] })

/** A delay from `at` to `until`, none once `until` has passed. */
const delayTo = (at: Instant, until: Instant): Duration.Duration =>
	Duration.millis(Math.max(0, Number(until) - Number(at)))

/** A step's wake at an attempt, beside its root. */
const stepWake = <F extends string>(flow: F, at: StepKey, attempt: bigint): Wake<F> => ({
	_tag: "Step",
	flow,
	root: at.root,
	step: at.step,
	attempt: AttemptNumber.make(Number(attempt))
})

/**
 * The rung of a ladder after `spent` attempts: the census's period, doubling per spent attempt, never past the longest
 * lease.
 */
export const rungMillis = (spent: number): number =>
	Math.min(backoffFirstMillis * 2 ** Math.max(0, spent - 1), backoffLastMillis)

/**
 * How many of a step's attempts before `next` were spent: every claimed attempt but those whose retry says it waited
 * without spending and those fenced on a refused credential; a claim whose holder vanished, recording neither, spent its
 * attempt.
 */
export const spentBefore = (
	claims: ReadonlyArray<ClaimRow>,
	retries: ReadonlyArray<RetryRow>,
	fenced: ReadonlyArray<FencedRow>,
	next: bigint
): number =>
	Arr.filter(
		claims,
		(c) =>
			c.attempt < next &&
			!Arr.some(retries, (r) => r.attempt === c.attempt && r.why !== "spent") &&
			!Arr.some(fenced, (f) => f.attempt === c.attempt)
	).length

/** What a step has spent before the attempt a turn runs: its spent attempts, which its next rung doubles over. */
interface Used {
	readonly attempts: number
}

/**
 * What refused a write, as a Refusal row records it: the law the refusal names first, by its identity, or `missing`
 * for an update at a key its relation holds no row at, which names no law.
 */
const lawOf = (error: Extract<Settled, { readonly _tag: "refused" }>): string =>
	Arr.match(gRuntime.namedLaws(error.refused), {
		onEmpty: () => error.refused.kind,
		onNonEmpty: ([first]) => String(first.id)
	})

/**
 * A write within `deadline`, judged at a reading of the database's instant `clock` takes: none where it was still
 * running at the deadline, as a write run again on each transient refusal can be (Settled).
 */
export const written = <A, R>(
	write: Effect.Effect<A, Settled, R>,
	clock: Effect.Effect<Instant, Settled, gRuntime.CallDeadline>,
	deadline: Instant
): Effect.Effect<Option.Option<A>, Settled, R | gRuntime.CallDeadline> =>
	Effect.flatMap(clock, (at) => Effect.timeoutOption(write, delayTo(at, deadline)))

/**
 * A step kind's typed port: its input, its declared read, its commit of what its body returned, `D`, its output and,
 * for a step that commits through a ChangeSet, that ChangeSet's input, and its typed failure.
 */
export interface StepPort<I, Rows, D, E> {
	readonly input: (at: StepKey) => Effect.Effect<Option.Option<I>, Settled, gRuntime.CallDeadline>
	readonly read: (input: I) => Effect.Effect<Rows, Settled, gRuntime.CallDeadline>
	readonly commit: (
		done: { readonly turn: Turn; readonly input: I; readonly rows: Rows } & D
	) => Effect.Effect<Committed, Settled, gRuntime.CallDeadline>
	readonly fail: (failed: {
		readonly turn: Turn
		readonly input: I
		readonly rows: Rows
		readonly error: E
	}) => Effect.Effect<gRuntime.WriteOutcome<unknown, string>, Settled, gRuntime.CallDeadline>
}

/**
 * What a runner runs: a step kind's body, or a finish's over its scope's input and its children's endings, which fails
 * with its typed error or with `Later`, its source's named delay.
 */
export interface Runnable<I, Rows, D, E, R> {
	readonly name: string
	readonly uses: ReadonlyArray<Use>
	readonly retry: Again
	readonly waits: Again
	/** The facts it awaits beside its input, none for a finish. */
	readonly awaits: ReadonlyArray<{ readonly relation: { readonly name: string } }>
	readonly body: (input: I, rows: Rows) => Effect.Effect<D, E | Later, R>
}

/** A wait for a write still running at its turn's deadline: due again at once. */
const stillRunning: Ran = { kind: "waited", why: "transient", after: atOnce }

/**
 * A kind's runner: its input, its declared read in one read-only call, its body under the turn's deadline from the
 * turn's reading `at`, and the write its exit decides, each write retried in place while transient and its spawns due
 * from a fresh reading of the database's instant `clock` takes. A defect or an interruption spends the attempt.
 */
export const runnerOf = <I, Rows, D, E, R>(
	runnable: Runnable<I, Rows, D, E, R>,
	port: StepPort<I, Rows, D, E>,
	finishes: Option.Option<string>
): StepRunner<R> => ({
	kind: runnable.name,
	uses: runnable.uses,
	retry: runnable.retry,
	waits: runnable.waits,
	awaits: Arr.map(runnable.awaits, (awaited) => awaited.relation.name),
	finishes,
	run: Effect.fn(`den.turn.${runnable.name}`)(function* (
		turn: Turn,
		at: Instant,
		clock: Effect.Effect<Instant, Settled, gRuntime.CallDeadline>
	) {
		const input = yield* Effect.result(port.input(turn))
		if (input._tag === "Failure") {
			return { kind: "error", error: input.failure } satisfies Ran
		}
		if (Option.isNone(input.success)) {
			return { kind: "spent", detail: "the step has no input" } satisfies Ran
		}
		const read = input.success.value
		const found = yield* Effect.result(port.read(read))
		if (found._tag === "Failure") {
			return { kind: "error", error: found.failure } satisfies Ran
		}
		const rows = found.success
		const exit = yield* runnable
			.body(read, rows)
			.pipe(Effect.timeoutOption(delayTo(at, turn.deadline)), Effect.exit)
		if (Exit.isFailure(exit)) {
			const typed = Exit.findErrorOption(exit)
			if (Option.isNone(typed)) {
				return { kind: "spent", detail: Cause.pretty(exit.cause) } satisfies Ran
			}
			const failure = typed.value
			if (failure instanceof Later) {
				return { kind: "waited", why: "later", after: failure.after } satisfies Ran
			}
			return yield* Effect.match(
				written(port.fail({ turn, input: read, rows, error: failure }), clock, turn.deadline),
				{
					onFailure: (error): Ran => ({ kind: "error", error }),
					onSuccess: (outcome): Ran => (Option.isSome(outcome) ? { kind: "failed" } : stillRunning)
				}
			)
		}
		if (Option.isNone(exit.value)) {
			return { kind: "spent", detail: "the body ran past the turn's deadline" } satisfies Ran
		}
		return yield* Effect.match(
			written(port.commit({ turn, input: read, rows, ...exit.value.value }), clock, turn.deadline),
			{
				onFailure: (error): Ran => ({ kind: "error", error }),
				onSuccess: (outcome): Ran =>
					Option.isSome(outcome) ? { kind: "committed", committed: outcome.value } : stillRunning
			}
		)
	})
})

/** The reads a turn needs, any failure but the deployment's fault a wait with no attempt spent. */
const readOr = <A, F extends string>(
	read: Effect.Effect<A, Settled, gRuntime.CallDeadline>,
	wake: Wake<F>
): Effect.Effect<A, Ending<F>, gRuntime.CallDeadline> =>
	Effect.mapError(read, (error) =>
		fencedOr(error, wake, { kind: "waiting", wake, why: "unread", until: Option.none() })
	)

/**
 * The ending of a write that failed: fenced on the deployment's fault, lost when another fact already holds its key,
 * and otherwise a wait with no attempt spent.
 */
const unwritten = <F extends string>(
	lost: (error: Settled) => boolean,
	error: Settled,
	wake: Wake<F>
): Ending<F> =>
	fencedOr(
		error,
		wake,
		lost(error)
			? { kind: "lost", wake }
			: { kind: "waiting", wake, why: "unread", until: Option.none() }
	)

/** The root `root` of a graph, by its own scope: none once it is gone. */
const rootOf = <R, F extends string>(
	ledger: Ledger<R, F>,
	root: g.Sha256
): Effect.Effect<Option.Option<RootView>, Settled, gRuntime.CallDeadline> =>
	Effect.map(
		ledger.scopeOf({ root, scope: root }),
		Option.filter((s): s is RootView => s.place === "root")
	)

/**
 * Why work under `root` keeps waiting at `at`: its root kind's window shut, or its root kind or something it uses (a
 * resource or a pause handle) paused.
 */
const gate = <R, F extends string>(
	ledger: Ledger<R, F>,
	root: Option.Option<RootView>,
	uses: ReadonlyArray<Use>,
	at: Instant
): Effect.Effect<
	Option.Option<{ readonly why: Wait; readonly until: Option.Option<Instant> }>,
	Settled,
	gRuntime.CallDeadline
> =>
	Effect.gen(function* () {
		const window = Option.map(root, (r) => r.runner.window)
		if (Option.exists(window, (w) => !isOpen(w, at))) {
			return Option.some({
				why: "window",
				until: Option.map(window, (w) => opensAt(w, at))
			} as const)
		}
		const live = yield* ledger.coordination.paused
		const paused = Arr.map(live, (row) => row.target)
		if (
			Arr.some(
				pausedBy(
					Option.map(root, (r) => r.kind),
					uses
				),
				(target) => Arr.contains(paused, target)
			)
		) {
			return Option.some({ why: "paused", until: Option.none() } as const)
		}
		return Option.none()
	})

/** The wake for a step's next attempt, as its claims, retries and fences stand (Standing): none while a claim holds it. */
const nextWake = <R, F extends string>(
	ledger: Ledger<R, F>,
	step: StepKey
): Effect.Effect<Option.Option<Onward<F>>, Settled, gRuntime.CallDeadline> =>
	Effect.gen(function* () {
		const at = yield* ledger.now
		const result = yield* ledger.resultOf(step)
		if (Option.isSome(result)) {
			return Option.none()
		}
		const claims = yield* ledger.claimsOf(step)
		const retries = yield* ledger.retriesOf(step)
		const fenced = yield* ledger.fencedOf(step)
		const stands = standing(claims, retries, fenced, at)
		switch (stands.kind) {
			case "held":
				return Option.none()
			case "first":
				return Option.some({ wake: stepWake(ledger.flow, step, 0n), delay: Duration.zero })
			case "next":
				return Option.some({
					wake: stepWake(ledger.flow, step, stands.attempt),
					delay: Duration.zero
				})
		}
	})

/** How long after `now` a spawned step is first due: its delay, or until its instant, at once where no reading was had. */
const spawnDelay = (due: SpawnDue, now: Option.Option<Instant>): Duration.Duration => {
	switch (due.kind) {
		case "after":
			return Duration.millis(Number(due.delay))
		case "at":
			return Option.match(now, {
				onNone: () => Duration.zero,
				onSome: (at) => delayTo(at, due.instant)
			})
	}
}

/**
 * The wakes of what a commit or an admission spawned, each an exact timer: a step after its delay, or at its input's
 * instant, timed from a reading of the database's clock taken once the call has committed (none needed where no step is
 * timed), and each ready finish at once. A timed step whose reading fails is rung at once: its wake finds it not yet due
 * and rings itself again at its instant, and the census is the net.
 */
const spawnedRings = <R, F extends string>(
	ledger: Ledger<R, F>,
	root: g.Sha256,
	spawned: Spawned
): Effect.Effect<ReadonlyArray<Onward<F>>, never, gRuntime.CallDeadline> =>
	Effect.map(
		Arr.some(spawned.steps, (s) => s.due.kind === "at")
			? Effect.option(ledger.now)
			: Effect.succeedNone,
		(now): ReadonlyArray<Onward<F>> => [
			...Arr.map(spawned.steps, (s) => ({
				wake: stepWake(ledger.flow, { root, step: s.step }, 0n),
				delay: spawnDelay(s.due, now)
			})),
			...Arr.map(spawned.finishes, (finish) => ({
				wake: stepWake(ledger.flow, { root, step: finish }, 0n),
				delay: Duration.zero
			}))
		]
	)

/**
 * What a step's end rings on: what it spawned, its scope's finish once its last child ended, and, for a finish, its
 * root's exclusivity seat given back, the roots waiting on it (queuedOn), and its parent's finish once that scope was
 * the parent's last open child.
 */
const settled = <R, F extends string>(
	ledger: Ledger<R, F>,
	runner: StepRunner<R>,
	{ root, scope }: ScopeKey,
	spawned: Spawned
): Effect.Effect<ReadonlyArray<Onward<F>>, never, gRuntime.CallDeadline> =>
	Effect.gen(function* () {
		const children = yield* spawnedRings(ledger, root, spawned)
		const ready = (s: g.Sha256) =>
			Effect.flatMap(ledger.unended({ root, scope: s }), (busy) =>
				busy ? Effect.succeedNone : nextWake(ledger, { root, step: finishStep(s) })
			)
		if (Option.isNone(runner.finishes)) {
			const finish =
				Arr.isReadonlyArrayEmpty(spawned.steps) && Arr.isReadonlyArrayEmpty(spawned.finishes)
					? yield* ready(scope)
					: Option.none()
			return [...children, ...Option.toArray(finish)]
		}
		const freed = yield* exclusiveOf(ledger, { root, scope })
		yield* releaseExclusive(ledger, freed)
		const parent = yield* Effect.map(ledger.scopeOf({ root, scope }), Option.flatMap(parentOf))
		const upward = Option.isSome(parent) ? yield* ready(parent.value) : Option.none()
		const queued = yield* queuedOn(ledger, freed)
		return [...children, ...Option.toArray(upward), ...queued]
	}).pipe(Effect.orElseSucceed((): ReadonlyArray<Onward<F>> => []))

/**
 * How a claimed attempt ended without a result: `spent`, its attempt spent; `waited`, a wait that spends nothing, due
 * again `after` the write that records it, for a write still running or a source's named delay; or `fenced`, a call met
 * the deployment's fault, which spends nothing either.
 */
type Unfinished =
	| { readonly kind: "spent" }
	| { readonly kind: "waited"; readonly why: "transient" | "later"; readonly after: Delay }
	| { readonly kind: "fenced"; readonly fault: Fault }

/**
 * An attempt that ended without a result, recorded at a reading of the database's instant: a spent one's retry due a
 * rung later, or the step failed where it is not tried again; a wait recorded as a retry that spent nothing, due its
 * delay after the write (at once for a write still running, the source's own for a `Later`), whose next attempt it
 * rings then, or, for a `Later` of a step that does not wait on its source, the step failed as a spent attempt of a
 * step not tried again fails it; a fenced one recorded as fenced, where its own login still can, so it spends
 * nothing, no lapse of its claim counts it spent, and it waits on the deployment: it rings nothing, and the census rings
 * its step only once the commits' login is let in again, so no body runs while the deployment stays broken and the
 * step never fails of it.
 */
const ended = <R, F extends string>(
	ledger: Ledger<R, F>,
	runner: StepRunner<R>,
	turn: Turn,
	used: Used,
	how: Unfinished,
	wake: Wake<F>
): Effect.Effect<Ending<F>, never, gRuntime.CallDeadline> =>
	Effect.gen(function* () {
		const at = yield* readOr(ledger.now, wake)
		const next = stepWake(ledger.flow, turn, turn.attempt + 1n)
		switch (how.kind) {
			case "spent": {
				const total = used.attempts + 1
				if (!goesAgain(runner.retry)) {
					return yield* recorded(ledger, ledger.exhaust(turn), wake, {
						kind: "failed",
						wake,
						why: "attempts"
					})
				}
				const rung = rungMillis(total)
				return yield* recorded(
					ledger,
					ledger.retry({
						step: turn.step,
						root: turn.root,
						attempt: turn.attempt,
						delay: delayOf(rung),
						why: "spent"
					}),
					wake,
					{ kind: "retry", wake: next, delay: Duration.millis(rung) }
				)
			}
			case "waited":
				if (how.why === "later" && !goesAgain(runner.waits)) {
					return yield* recorded(ledger, ledger.exhaust(turn), wake, {
						kind: "failed",
						wake,
						why: "waits"
					})
				}
				return yield* recorded(
					ledger,
					ledger.retry({
						step: turn.step,
						root: turn.root,
						attempt: turn.attempt,
						delay: how.after,
						why: how.why
					}),
					wake,
					{
						kind: "waiting",
						wake: next,
						why: how.why,
						until: Option.some(instantOf(Number(at) + Number(how.after)))
					}
				)
			case "fenced":
				return yield* recorded(
					ledger,
					ledger.fence({ step: turn.step, root: turn.root, attempt: turn.attempt }),
					wake,
					{ kind: "fenced", wake, fault: how.fault }
				)
		}
	}).pipe(Effect.catch((ending: Ending<F>) => Effect.succeed(ending)))

/** The ending a write's outcome gives: `ok` once written, lost when another fact holds its key, else a wait. */
const recorded = <R, F extends string>(
	ledger: Ledger<R, F>,
	write: Effect.Effect<gRuntime.WriteOutcome<unknown, string>, Settled, gRuntime.CallDeadline>,
	wake: Wake<F>,
	ok: Ending<F>
): Effect.Effect<Ending<F>, never, gRuntime.CallDeadline> =>
	Effect.match(write, {
		onFailure: (error) => unwritten(ledger.lost, error, wake),
		onSuccess: (): Ending<F> => ok
	})

/** The ending of what a runner did: a refusal recorded, a commit whose answer never came read back. */
const endingOf = <R, F extends string>(
	ledger: Ledger<R, F>,
	runner: StepRunner<R>,
	turn: Turn,
	ran: Ran,
	used: Used,
	wake: Wake<F>
): Effect.Effect<Ending<F>, never, gRuntime.CallDeadline> => {
	switch (ran.kind) {
		case "committed":
			return Effect.succeed({ kind: "done", wake, spawned: ran.committed.spawned })
		case "failed":
			return Effect.succeed({ kind: "failed", wake, why: "error" })
		case "waited":
			return ended(ledger, runner, turn, used, ran, wake)
		case "spent":
			return Effect.andThen(
				Effect.annotateCurrentSpan("den.spent", ran.detail),
				ended(ledger, runner, turn, used, { kind: "spent" }, wake)
			)
		case "error": {
			const error = ran.error
			switch (error._tag) {
				case "stale":
				case "credentialRefused":
					return ended(ledger, runner, turn, used, { kind: "fenced", fault: error }, wake)
				case "refused":
					return ledger.lost(error)
						? Effect.succeed({ kind: "lost", wake })
						: recorded(ledger, ledger.refuse(turn, lawOf(error)), wake, {
								kind: "failed",
								wake,
								why: "law"
							})
				case "commitUnknown":
					return ledger.heldOf(turn).pipe(
						Effect.option,
						Effect.flatMap((held) =>
							held.pipe(Option.flatten, Option.contains(turn.attempt))
								? Effect.succeed<Ending<F>>({
										kind: "done",
										wake,
										spawned: { steps: [], finishes: [] }
									})
								: ended(ledger, runner, turn, used, { kind: "spent" }, wake)
						)
					)
				case "unavailable":
				case "transport":
				case "input":
				case "paramRejected":
				case "outsideWorld":
				case "route":
				case "tokenRefused":
				case "tokenExpired":
				case "failed":
					return Effect.andThen(
						Effect.annotateCurrentSpan("den.spent", error.message),
						ended(ledger, runner, turn, used, { kind: "spent" }, wake)
					)
			}
		}
	}
}

/**
 * A claim's end: the attempt the database stamped with the seats its write holds, or the ending of a claim that found no
 * seat, lost or failed.
 */
type Claimed<F extends string> =
	| { readonly kind: "claimed"; readonly attempt: bigint; readonly seats: ReadonlyArray<SeatAt> }
	| { readonly kind: "ended"; readonly ending: Ending<F> }

/**
 * Claims a step's next attempt for `budget` with one seat of each of `seated`, the resources it uses, in one write:
 * the attempt the database stamped; waiting on seats when some resource has no seat free at `at`; lost when another
 * claim of the step stands unended; or the ending of a write that failed. A seat another claim took between the read
 * and the claim refuses the claim whole on the live holds' key, and the seats are picked again from a fresh read, so it
 * ends once it claims or finds no seat free.
 */
const claimSeated = <R, F extends string>(
	ledger: Ledger<R, F>,
	at: Instant,
	wake: Wake<F>,
	claim: Rooted<Omit<ClaimOf, "seats">>,
	seated: ReadonlyArray<Resource>
): Effect.Effect<Claimed<F>, Ending<F>, gRuntime.CallDeadline> =>
	Effect.gen(function* () {
		const live = Arr.isReadonlyArrayEmpty(seated) ? [] : yield* readOr(ledger.holds, wake)
		const taken = seatsFor(seated, live, at)
		if (Option.isNone(taken)) {
			return {
				kind: "ended",
				ending: { kind: "waiting", wake, why: "seats", until: Option.none() }
			} satisfies Claimed<F>
		}
		const lapsed = [
			...claim.lapsed,
			...Arr.map(taken.value.lapsed, (h) => ({ step: h.step, root: h.root, attempt: h.attempt }))
		]
		const outcome = yield* Effect.result(
			ledger.claim({ ...claim, seats: taken.value.seats, lapsed })
		)
		if (outcome._tag === "Success") {
			return {
				kind: "claimed",
				attempt: outcome.success,
				seats: taken.value.seats
			} satisfies Claimed<F>
		}
		if (ledger.seatTaken(outcome.failure)) {
			return yield* claimSeated(ledger, at, wake, claim, seated)
		}
		return {
			kind: "ended",
			ending: unwritten(ledger.lost, outcome.failure, wake)
		} satisfies Claimed<F>
	})

/**
 * Serves one wake of a step's attempt: refuses a wake that names no pending step or not its next attempt, waits for its
 * due instant, its windows, its pauses and, for a finish, its scope's last child; fails it where an attempt was spent
 * and it is not tried again;
 * claims it with its seats in one write, its lease the time its invocation has left at its reading of the database's
 * instant, so the lease ends at `ends` (its invocation's end) read from the claim's own clock, runs its kind's turn, whose end gives its
 * seats back, and rings on what its end made eligible.
 */
const serveStep = <R, F extends string>(
	ledgers: Ledgers<R, F>,
	ledger: Ledger<R, F>,
	wake: Extract<Wake<F>, { readonly _tag: "Step" }>,
	ends: Instant
): Effect.Effect<Served<F>, Ending<F>, R | gRuntime.CallDeadline> =>
	Effect.gen(function* () {
		const { step, root } = wake
		const at = yield* readOr(ledger.now, wake)
		const located = yield* readOr(ledger.stepOf(wake), wake)
		if (Option.isNone(located)) {
			return served({ kind: "lost", wake })
		}
		const { runner, scope, due: first } = located.value
		const result = yield* readOr(ledger.resultOf(wake), wake)
		if (Option.isSome(result)) {
			return served({ kind: "lost", wake })
		}
		const claims = yield* readOr(ledger.claimsOf(wake), wake)
		const retries = yield* readOr(ledger.retriesOf(wake), wake)
		const fenced = yield* readOr(ledger.fencedOf(wake), wake)
		const stands = standing(claims, retries, fenced, at)
		if (stands.kind === "held") {
			return served({ kind: "lost", wake })
		}
		const next = stands.kind === "next" ? stands.attempt : 0n
		if (BigInt(wake.attempt) !== next) {
			return served({ kind: "lost", wake })
		}
		const due = stands.kind === "next" ? stands.due : first
		if (due > at) {
			return {
				ending: { kind: "waiting", wake, why: "due", until: Option.some(due) },
				onward: [{ wake, delay: delayTo(at, due) }]
			} satisfies Served<F>
		}
		const graph = yield* readOr(rootOf(ledger, root), wake)
		const shut = yield* readOr(gate(ledger, graph, runner.uses, at), wake)
		if (Option.isSome(shut)) {
			return {
				ending: { kind: "waiting", wake, why: shut.value.why, until: shut.value.until },
				onward: shut.value.until.pipe(
					Option.toArray,
					Arr.map((until) => ({
						wake,
						delay: delayTo(at, until)
					}))
				)
			} satisfies Served<F>
		}
		if (Option.isSome(runner.finishes)) {
			const busy = yield* readOr(ledger.unended({ root, scope }), wake)
			if (busy) {
				return served({ kind: "waiting", wake, why: "unready", until: Option.none() })
			}
		}
		if (Arr.isReadonlyArrayNonEmpty(runner.awaits)) {
			const unmet = yield* readOr(ledger.awaiting(wake), wake)
			if (unmet) {
				return served({ kind: "waiting", wake, why: "awaiting", until: Option.none() })
			}
		}
		const used: Used = { attempts: spentBefore(claims, retries, fenced, next) }
		const deadline = instantOf(Number(ends) - leaseMarginMillis)
		const budget = delayOf(Number(ends) - Number(at))
		const exhausted = used.attempts > 0 && !goesAgain(runner.retry)
		const lapsed = lapsedAttempt(claims, retries, fenced, at).pipe(
			Option.toArray,
			Arr.map((attempt) => ({
				step,
				root,
				attempt
			}))
		)
		const claimed = yield* claimSeated(
			ledger,
			at,
			wake,
			{ step, root, budget, lapsed },
			exhausted ? [] : seatedOf(runner.uses)
		)
		if (claimed.kind === "ended") {
			return served(claimed.ending)
		}
		const turn: Turn = { step, root, attempt: claimed.attempt, scope, deadline }
		if (exhausted) {
			const failed = yield* recorded(ledger, ledger.exhaust(turn), wake, {
				kind: "failed",
				wake,
				why: "attempts"
			})
			return {
				ending: failed,
				onward: yield* settledOn(ledger, runner, { root, scope }, failed, claimed.seats)
			}
		}
		const ran = yield* runner.run(turn, at, ledger.now)
		const ending = yield* endingOf(ledger, runner, turn, ran, used, wake)
		const onward = yield* settledOn(ledger, runner, { root, scope }, ending, claimed.seats)
		const readied =
			ran.kind === "committed" ? yield* readiedBy(ledgers, writtenBy(ran.committed.outcome)) : []
		return { ending, onward: [...onward, ...readied] }
	})

/**
 * The app's relations a commit's outcome added rows to or put rows into, whose rows may complete a step's awaited fact:
 * read off what the commit did, so a commit through a ChangeSet rings what its rows touched, whatever members it holds.
 */
const writtenBy = (outcome: gRuntime.WriteOutcome<unknown, string>): ReadonlyArray<string> =>
	outcome._tag === "accepted"
		? Arr.flatMap(Record.toEntries(outcome.counts), ([relation, c]) =>
				c.added > 0n || c.put > 0n ? [relation] : []
			)
		: []

/**
 * The steps a commit that wrote `wrote` made ready, in every flow the app runs whose step kinds await a fact of one of
 * those relations: the commit completed the pair of a step spawned before its fact, so it rings that step, as a spawn
 * rings a step whose fact came first. A read that fails rings nothing: the census heals it.
 */
const readiedBy = <R, F extends string>(
	ledgers: Ledgers<R, F>,
	wrote: ReadonlyArray<string>
): Effect.Effect<ReadonlyArray<Onward<F>>, never, gRuntime.CallDeadline> =>
	Effect.map(
		Effect.forEach(
			Arr.filter(ledgersIn(ledgers), (l) =>
				Arr.some(l.awaits, (relation) => Arr.contains(wrote, relation))
			),
			(l) =>
				Effect.map(l.ready, (steps) =>
					Arr.map(steps, (step): Onward<F> => ({
						wake: stepWake(l.flow, step, 0n),
						delay: Duration.zero
					}))
				).pipe(Effect.orElseSucceed((): ReadonlyArray<Onward<F>> => []))
		),
		Arr.flatten
	)

/**
 * The waiters a claimed attempt's end rings, once it gave back `freed`: the steps eligibility finds due at a fresh
 * reading of the scheduler's snapshot, one statement, that wait on a resource it held a seat of, as many as the seats it
 * finds free, the oldest root first. A step that found no seat free ended waiting and rang nothing, so the end of the
 * attempt that held the seat rings it, as that end made it eligible; without it, a fan-out of N steps on S seats would
 * run S at each census tick. An attempt that held no seat reads nothing. A read that fails rings nothing: the census
 * heals it.
 */
const waitersOf = <R, F extends string>(
	ledger: Ledger<R, F>,
	freed: ReadonlyArray<SeatAt>
): Effect.Effect<ReadonlyArray<Onward<F>>, never, gRuntime.CallDeadline> =>
	Arr.isReadonlyArrayEmpty(freed)
		? Effect.succeed([])
		: Effect.zipWith(ledger.snapshot, ledger.now, (snapshot, at) => {
				const waits = (wake: Wake<F>): boolean =>
					wake._tag === "Step" &&
					Arr.some(
						snapshot.steps,
						(p) =>
							g.Sha256.equals(p.step, wake.step) &&
							Arr.some(seatedOf(p.runner.uses), (r) =>
								Arr.some(freed, (seat) => seat.resource === r.name)
							)
					)
				return Arr.map(
					Arr.filter(eligible(ledger, snapshot, at).wakes, waits),
					(wake): Onward<F> => ({
						wake,
						delay: Duration.zero
					})
				)
			}).pipe(Effect.orElseSucceed((): ReadonlyArray<Onward<F>> => []))

/**
 * The roots a finish's end rings, once it gave back the exclusivity seats `freed`: each seat's queue head from its
 * holder's request instant (queueFrom), one probe a seat. A root that met its seat held ended waiting and rang nothing,
 * so the end of the holder rings the next, as that end made it eligible; without it, a queue would admit one root per
 * census tick. A read that fails rings nothing: the census heals it.
 */
const queuedOn = <R, F extends string>(
	ledger: Ledger<R, F>,
	freed: ReadonlyArray<ExclusiveRow>
): Effect.Effect<ReadonlyArray<Onward<F>>, never, gRuntime.CallDeadline> =>
	Effect.map(
		Effect.forEach(freed, (f) =>
			Effect.map(ledger.queueHead({ key: f.key, from: f.at }), (head): ReadonlyArray<Onward<F>> =>
				head.pipe(
					Option.toArray,
					Arr.map((h) => ({
						wake: { _tag: "Admit", flow: ledger.flow, scope: h.scope },
						delay: Duration.zero
					}))
				)
			).pipe(Effect.orElseSucceed((): ReadonlyArray<Onward<F>> => []))
		),
		Arr.flatten
	)

/**
 * What an ending rings on: a step's end settles its scope; a retry or a timed wait rings its own next attempt; and an
 * attempt that held seats, `freed`, rings the waiters its end made eligible (waitersOf), whatever its ending.
 */
const settledOn = <R, F extends string>(
	ledger: Ledger<R, F>,
	runner: StepRunner<R>,
	scope: ScopeKey,
	ending: Ending<F>,
	freed: ReadonlyArray<SeatAt>
): Effect.Effect<ReadonlyArray<Onward<F>>, never, gRuntime.CallDeadline> => {
	const ringAt = (
		wake: Wake<F>,
		until: Instant
	): Effect.Effect<ReadonlyArray<Onward<F>>, never, gRuntime.CallDeadline> =>
		Effect.match(ledger.now, {
			onFailure: (): ReadonlyArray<Onward<F>> => [],
			onSuccess: (at) => [{ wake, delay: delayTo(at, until) }]
		})
	const own = ((): Effect.Effect<ReadonlyArray<Onward<F>>, never, gRuntime.CallDeadline> => {
		switch (ending.kind) {
			case "done":
				return settled(ledger, runner, scope, ending.spawned)
			case "failed":
				return settled(ledger, runner, scope, { steps: [], finishes: [] })
			case "retry":
				return Effect.succeed([{ wake: ending.wake, delay: ending.delay }])
			case "waiting":
				return Option.match(ending.until, {
					onNone: () => Effect.succeed([]),
					onSome: (until) => ringAt(ending.wake, until)
				})
			case "admitted":
			case "skipped":
			case "lost":
			case "fenced":
			case "censused":
			case "unserved":
			case "replaced":
				return Effect.succeed([])
		}
	})()
	return Effect.zipWith(own, waitersOf(ledger, freed), (mine, waiters) => [...mine, ...waiters])
}

/**
 * Serves one wake of a root's admission: refuses a root already admitted or skipped, waits for its window, its pause and
 * its precondition (the flows it names idle), and, when another live root of its kind holds its exclusivity seat,
 * records it skipped, or, for a seat it waits for, waits, as it does behind an earlier root of the seat's queue (its
 * head read by two probes, queueHeadOf); the seat's turn key lets one taker in. Otherwise it writes its start's children at every depth and every finish, and rings them on, or its
 * finish at once when it started nothing.
 */
const serveAdmit = <R, F extends string>(
	ledger: Ledger<R, F>,
	wake: Extract<Wake<F>, { readonly _tag: "Admit" }>
): Effect.Effect<Served<F>, Ending<F>, gRuntime.CallDeadline> =>
	Effect.gen(function* () {
		const scope = wake.scope
		const at = yield* readOr(ledger.now, wake)
		const viewed = yield* readOr(ledger.scopeOf({ root: scope, scope }), wake)
		if (
			Option.isNone(viewed) ||
			viewed.value.place === "child" ||
			viewed.value.admission !== "requested"
		) {
			return served({ kind: "lost", wake })
		}
		const view = viewed.value
		const root = view.runner
		const shut = yield* readOr(gate(ledger, Option.some(view), [], at), wake)
		if (Option.isSome(shut)) {
			return {
				ending: { kind: "waiting", wake, why: shut.value.why, until: shut.value.until },
				onward: shut.value.until.pipe(
					Option.toArray,
					Arr.map((until) => ({
						wake,
						delay: delayTo(at, until)
					}))
				)
			} satisfies Served<F>
		}
		const precondition = root.precondition
		if (precondition.kind === "idle") {
			const busy = yield* readOr(ledger.busy, wake)
			if (Arr.some(precondition.flows, (f) => Arr.contains(busy, f.name))) {
				return served({ kind: "waiting", wake, why: "precondition", until: Option.none() })
			}
		}
		const seat = contendedSeat(view)
		if (Option.isSome(seat)) {
			const { key, contended } = seat.value
			const waiting = served({ kind: "waiting", wake, why: "exclusive", until: Option.none() })
			if (contended === "wait") {
				const head = yield* readOr(queueHeadOf(ledger, { kind: view.kind, key }), wake)
				if (Option.exists(head, (h) => !g.Sha256.equals(h.scope, scope))) {
					return waiting
				}
			}
			const seated = yield* readOr(
				holdExclusive(ledger, { kind: view.kind, key, scope, at: view.at }),
				wake
			)
			if (seated.kind === "taken" && contended === "wait") {
				return waiting
			}
			if (seated.kind === "taken") {
				const by = seated.by.scope
				const skipped = yield* recorded(ledger, ledger.skip(scope, by), wake, {
					kind: "skipped",
					wake,
					by
				})
				return served(skipped)
			}
		}
		const admitted = yield* Effect.result(root.admit(scope))
		if (admitted._tag === "Failure") {
			return served(unwritten(ledger.lost, admitted.failure, wake))
		}
		if (Option.isNone(admitted.success)) {
			return served({ kind: "lost", wake })
		}
		const spawned = admitted.success.value.spawned
		return {
			ending: { kind: "admitted", wake, spawned },
			onward: yield* spawnedRings(ledger, scope, spawned)
		}
	})

/**
 * An app's flows: each its ledger by its name, one for every flow of the app's roster F and for no other, and the roster
 * in its order, which a census ticks and whose first flow's clock, the database's, it reads. The app's generated roster
 * module builds it (its `ledgersOf`, which takes a ledger of every flow it names), and each flow's fragment names its
 * flow in that roster, so every flow whose fragment the app's schema holds is served and every wake of the app, whose
 * flow is one of the roster's, finds its ledger.
 */
export interface Ledgers<R, F extends string> {
	readonly roster: Arr.NonEmptyReadonlyArray<F>
	readonly of: { readonly [K in F]: Ledger<R, K> }
}

/** An app's ledgers, in its roster's order. */
export const ledgersIn = <R, F extends string>(
	ledgers: Ledgers<R, F>
): Arr.NonEmptyReadonlyArray<Ledger<R, F>> => Arr.map(ledgers.roster, (flow) => ledgers.of[flow])

/**
 * Serves a period's census (runtime/census.ts): every flow's due wakes rung at once and the next period's census when
 * it starts. A census that read nothing still rings the next.
 */
const serveCensus = <R, F extends string>(
	ledgers: Ledgers<R, F>,
	wake: Extract<Wake<F>, { readonly _tag: "Census" }>
): Effect.Effect<Served<F>, never, gRuntime.CallDeadline> =>
	census(ledgersIn(ledgers)).pipe(
		Effect.match({
			onFailure: (): Served<F> => ({ ending: { kind: "censused", wake, rung: 0 }, onward: [] }),
			onSuccess: (done): Served<F> => ({
				ending: { kind: "censused", wake, rung: done.due.length },
				onward: [
					...Arr.map(done.due, (due): Onward<F> => ({ wake: due, delay: Duration.zero })),
					done.next
				]
			})
		})
	)

/**
 * Serves one wake under the invocation that ends at `ends`. It never fails: every failure is an ending, and the runtime
 * acknowledges every wake.
 */
export const serve = <R, F extends string>(
	ledgers: Ledgers<R, F>,
	wake: Wake<F>,
	ends: Instant
): Effect.Effect<Served<F>, never, R | gRuntime.CallDeadline> => {
	switch (wake._tag) {
		case "Census":
			return serveCensus(ledgers, wake)
		case "Step":
			return serveStep(ledgers, ledgers.of[wake.flow], wake, ends).pipe(
				Effect.catch((ending: Ending<F>) => Effect.succeed(served(ending)))
			)
		case "Admit":
			return serveAdmit(ledgers.of[wake.flow], wake).pipe(
				Effect.catch((ending: Ending<F>) => Effect.succeed(served(ending)))
			)
	}
}

/**
 * The deploy step's promotion of the deployment `Host` names to serve its environment, in every flow the app runs, where
 * `serves` answers that the environment's front door serves this deployment now (den-vercel's alias probe, which asks
 * the production alias which deployment it serves): from then on a turn on any other deployment of the environment
 * ends `replaced`, writing nothing and ringing nothing, so a replaced deployment's chains, its census's among them, end
 * at their next ring. A flow its environment already serves this deployment in is left as it stands, and `serves` is
 * asked once, only where some flow is not. Each flow's environment is read before `serves` is asked, and its promotion
 * names the latest promotion that reading showed (Ledger's promote), so a promotion written after it, the new
 * deployment's once the alias moved, leaves this one writing nothing: a late tick on a deployment the alias has left
 * never takes the environment back, whatever order the database commits the two in, and a rollback, which moves the
 * alias back, promotes the deployment it moved back to.
 */
export const promoteIf = <R, F extends string, E, RS>(
	ledgers: Ledgers<R, F>,
	serves: Effect.Effect<boolean, E, RS>
): Effect.Effect<void, Settled | E, Host | RS | gRuntime.CallDeadline> =>
	Effect.gen(function* () {
		const host = yield* Host
		const asked = yield* Effect.cached(serves)
		yield* Effect.forEach(
			ledgersIn(ledgers),
			(ledger) =>
				Effect.gen(function* () {
					const reading = yield* ledger.reading(host.environment)
					const serving = Option.map(reading.serving, (s) => s.deployment)
					if (Option.contains(serving, host.deployment)) {
						return
					}
					if (yield* asked) {
						yield* ledger.promote(
							host,
							Option.map(reading.serving, (s) => s.at)
						)
					}
				}),
			{ discard: true }
		)
	})

/**
 * The promotion of the deployment `Host` names to serve its environment, in every flow the app runs, unasked: a deploy
 * step that knows its deployment is the one its environment's front door serves (promoteIf, its `serves` always yes).
 */
export const promote = <R, F extends string>(
	ledgers: Ledgers<R, F>
): Effect.Effect<void, Settled, Host | gRuntime.CallDeadline> =>
	promoteIf(ledgers, Effect.succeed(true))

/**
 * One invocation of `budget`: serves the wake it was woken for, then continues with the first of each turn's onward
 * wakes due at once while a turn's deadline and margin still fit, and rings the rest through the transport as each turn
 * ends, so no step waits for a delivery its invocation could have run itself. Its end is its first reading of the
 * database's instant plus its budget, and each turn's fit is judged at a reading of its own. The budget is every
 * grizzle call's deadline too, and the end of every wait between a call's attempts (callsWithin): the invocation is
 * den's request, so no call of it outlives the invocation.
 */
export const invoke = <R, F extends string>(
	ledgers: Ledgers<R, F>,
	wake: Wake<F>,
	budget: Duration.Duration
): Effect.Effect<ReadonlyArray<Ending<F>>, never, R | Transport | Host> =>
	invoked(ledgers, wake, budget).pipe(callsWithin(budget))

/** An invocation's turns (invoke), each grizzle call of them by the invocation's deadline. */
const invoked = <R, F extends string>(
	ledgers: Ledgers<R, F>,
	wake: Wake<F>,
	budget: Duration.Duration
): Effect.Effect<ReadonlyArray<Ending<F>>, never, R | Transport | Host | gRuntime.CallDeadline> =>
	Effect.gen(function* () {
		const transport = yield* Transport
		const host = yield* Host
		/**
		 * A turn's first reading, by the ledger a wake names, or by the first flow's for a census: the database's instant
		 * where the environment serves this deployment; the ending of a wake whose environment serves no deployment yet, and
		 * of one whose environment serves another deployment, which ends this deployment's chain there, writing nothing and
		 * ringing nothing.
		 */
		const judged = (
			ledger: Ledger<R, F>,
			serving: Wake<F>
		): Effect.Effect<Instant, Ending<F>, gRuntime.CallDeadline> =>
			Effect.flatMap(readOr(ledger.reading(host.environment), serving), (reading) =>
				Option.match(reading.serving, {
					onNone: () => Effect.fail<Ending<F>>({ kind: "unserved", wake: serving }),
					onSome: ({ deployment }) =>
						deployment === host.deployment
							? Effect.succeed(reading.now)
							: Effect.fail<Ending<F>>({ kind: "replaced", wake: serving, by: deployment })
				})
			)
		const readingOf = (
			serving: Wake<F>
		): Effect.Effect<Instant, Ending<F>, gRuntime.CallDeadline> => {
			switch (serving._tag) {
				case "Census":
					return judged(Arr.headNonEmpty(ledgersIn(ledgers)), serving)
				case "Step":
				case "Admit":
					return judged(ledgers.of[serving.flow], serving)
			}
		}
		const loop = (
			serving: Wake<F>,
			at: Instant,
			end: Instant,
			endings: ReadonlyArray<Ending<F>>
		): Effect.Effect<ReadonlyArray<Ending<F>>, never, R | Transport | gRuntime.CallDeadline> =>
			Effect.gen(function* () {
				const cause = { _tag: "Turn", by: serving, at: Number(at) } as const
				if (Number(at) + leaseMarginMillis >= Number(end)) {
					yield* transport.send([{ wake: serving, delay: Duration.zero, cause }])
					return endings
				}
				const turn = yield* serve(ledgers, serving, end)
				const [first, ...rest] = turn.onward
				const sofar = [...endings, turn.ending]
				const rung = (onward: ReadonlyArray<Onward<F>>) =>
					transport.send(Arr.map(onward, (o): Ring => ({ ...o, cause })))
				if (first === undefined || !Duration.isZero(first.delay)) {
					yield* rung(turn.onward)
					return sofar
				}
				yield* rung(rest)
				const next = yield* Effect.result(readingOf(first.wake))
				return next._tag === "Failure"
					? [...sofar, next.failure]
					: yield* loop(first.wake, next.success, end, sofar)
			})
		const started = yield* Effect.result(readingOf(wake))
		return started._tag === "Failure"
			? [started.failure]
			: yield* loop(
					wake,
					started.success,
					instantOf(Number(started.success) + Duration.toMillis(budget)),
					[]
				)
	})
