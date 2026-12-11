import type * as g from "@bjornpagen/grizzle"
import type * as gRuntime from "@bjornpagen/grizzle/runtime"
import { type Cron, Data, type Effect, Option, type Stream } from "effect"
import type { Again, Exclusive, Precondition, Use, Window } from "#algebra/kinds.ts"
import type { Delay, Instant } from "#runtime/identity.ts"
import type { Settled } from "#runtime/settled.ts"
import type { DeploymentId, EnvironmentName } from "#transport.ts"

/**
 * The ledger port: what den's runtime asks of a flow's relations, in den's own types. The module den generates for an
 * app's schema implements it over the app's served programs (den's over the flow's fragments, the commits over its app
 * role), so the runtime never names a grizzle program and grizzle never sees den's algebra.
 *
 * Three handles serve it: den's role (claims, retries, failures, admissions, requests and every read), den's
 * coordinator role (the turns of seats, exclusivity seats and pauses: the seat module's) and the flow's app role (each
 * step's commit, with the app's writes).
 */

/** A step's outcome, its Result: done with its output, or failed. */
export type Outcome = "done" | "failed"

/** Where a step is: its kind's runner, its owning scope, and the instant its first attempt is due. */
export interface Located<R> {
	readonly runner: StepRunner<R>
	readonly scope: g.Sha256
	readonly due: Instant
}

/**
 * A row as written: every row of a root's graph carries its root's scope, the key of grizzle's unit DenRoot it sits
 * under, which every write of it holds and a retirement clears.
 */
export type Rooted<A> = A & { readonly root: g.Sha256 }

/** A step by its key in its root's graph: its root, the unit's key, then the step, so its rows are one probe away. */
export type StepKey = Rooted<{ readonly step: g.Sha256 }>

/** A scope by its key in its root's graph: its root, then the scope; a root's own scope is its root. */
export type ScopeKey = Rooted<{ readonly scope: g.Sha256 }>

/** A step's attempt, in its root's graph: what a refusal or an exhaustion records its ending against. */
export type StepAt = StepKey & { readonly attempt: bigint }

/**
 * When a spawned step is first due: a delay after the spawning call's own reading of the database's clock, which the
 * statement adds, or the instant its input holds (kinds.ts `dueAt`), a value the database computed.
 */
export type SpawnDue =
	| { readonly kind: "after"; readonly delay: Delay }
	| { readonly kind: "at"; readonly instant: Instant }

/** A step a commit or an admission spawned, with when it is first due. */
export interface SpawnedStep {
	readonly step: g.Sha256
	readonly kind: string
	readonly due: SpawnDue
}

/**
 * What a commit or an admission spawned: steps at every depth (a child scope is admitted in the call that opens it, its
 * start's children with it), and the finishes of the scopes it opened that started nothing, ready at once.
 */
export interface Spawned {
	readonly steps: ReadonlyArray<SpawnedStep>
	readonly finishes: ReadonlyArray<g.Sha256>
}

/** What a commit or an admission wrote: grizzle's outcome, and the children it spawned. */
export interface Committed {
	readonly outcome: gRuntime.WriteOutcome<unknown, string>
	readonly spawned: Spawned
}

/**
 * A claim, as the ledger's Claim relation holds it: the step, its attempt, its place among the step's claims, which the
 * database stamps, and until when its lease holds. The claim is its turn's identity: no holder beside it.
 */
export interface ClaimRow {
	readonly step: g.Sha256
	readonly attempt: bigint
	readonly until: Instant
}

/** An attempt of a step of a root's graph. */
export interface AttemptOf {
	readonly step: g.Sha256
	readonly root: g.Sha256
	readonly attempt: bigint
}

/**
 * A claim as a turn asks for it: the step, how long its lease holds from the claim's own reading of the database's
 * clock, the seats it takes, which the claim's one write holds, and the attempts it names lapsed (its step's latest
 * claim, and each claim holding one of its seats), whose ends the write records where the database's instant has passed
 * their leases.
 */
export interface ClaimOf {
	readonly step: g.Sha256
	readonly budget: Delay
	readonly seats: ReadonlyArray<SeatAt>
	readonly lapsed: ReadonlyArray<AttemptOf>
}

/**
 * Why an attempt ended without a result: `spent`, it spent its attempt on the step's ladder; `transient`, a wait for a
 * write still running at the turn's deadline, run again on each transient refusal; `later`, a wait on its source,
 * which named when to call again. The two waits spend nothing; a `later` fails a step that does not wait on its source.
 */
export type RetryWhy = "spent" | "transient" | "later"

/** An attempt that ended without a result: the step, the attempt, when the next is due, and why it ended so. */
export interface RetryRow {
	readonly step: g.Sha256
	readonly attempt: bigint
	readonly at: Instant
	readonly why: RetryWhy
}

/** A retry as a turn records it: when the next attempt is due, its delay after the database's reading in the write. */
export interface RetryOf {
	readonly step: g.Sha256
	readonly attempt: bigint
	readonly delay: Delay
	readonly why: RetryWhy
}

/**
 * An attempt fenced on a refused credential: its commit's login was not let in, so it spent nothing and waits on the
 * deployment, with no due instant of its own; the census rings its step again once the commits' login is let in.
 */
export interface FencedRow {
	readonly step: g.Sha256
	readonly attempt: bigint
}

/** A turn of a step, once claimed: the step, its attempt, scope and root, and the deadline its body runs to. */
export interface Turn {
	readonly step: g.Sha256
	readonly root: g.Sha256
	readonly attempt: bigint
	readonly scope: g.Sha256
	readonly deadline: Instant
}

/**
 * What a kind's runner did: committed, recorded a typed failure, met a write's error, waited without spending its
 * attempt, or spent its attempt (a defect, an interruption, its deadline), the detail for its span. A wait is due again
 * `after` the write that records it: at once for a write still running at its deadline (run again on each transient
 * refusal, `transient`), or the delay its body's source named (`later`).
 */
export type Ran =
	| { readonly kind: "committed"; readonly committed: Committed }
	| { readonly kind: "failed" }
	| { readonly kind: "error"; readonly error: Settled }
	| { readonly kind: "waited"; readonly why: "transient" | "later"; readonly after: Delay }
	| { readonly kind: "spent"; readonly detail: string }

/** A step kind's runner: what the scheduler reads of its declaration, and its turn after the claim. */
export interface StepRunner<R> {
	readonly kind: string
	readonly uses: ReadonlyArray<Use>
	/** Whether it is tried again after a spent attempt. */
	readonly retry: Again
	/** Whether it waits on its source when the source answers `Later`. */
	readonly waits: Again
	/** The app's relations it awaits a fact of: none for a kind that awaits nothing, and for a finish. */
	readonly awaits: ReadonlyArray<string>
	/** The scope it finishes, for a finish; none for a step kind. */
	readonly finishes: Option.Option<string>
	/**
	 * The turn after its claim: `at` the turn's reading of the database's instant, and `clock` a fresh reading, for its
	 * commit's spawns and its writes' deadline.
	 */
	readonly run: (
		turn: Turn,
		at: Instant,
		clock: Effect.Effect<Instant, Settled, gRuntime.CallDeadline>
	) => Effect.Effect<Ran, never, R | gRuntime.CallDeadline>
}

/** A root kind's gates, its exclusivity seat's declaration, and its admission. */
export interface RootRunner {
	readonly window: Window
	readonly precondition: Precondition
	readonly exclusive: Exclusive<never>
	/**
	 * Writes the root's admission: its start's children at every depth and every finish, each step due its delay after
	 * the admission's own reading of the database's clock.
	 */
	readonly admit: (
		scope: g.Sha256
	) => Effect.Effect<Option.Option<Committed>, Settled, gRuntime.CallDeadline>
}

/** How a root stands toward its admission: requested and not yet admitted, admitted, or recorded skipped. */
export type Admission = "requested" | "admitted" | "skipped"

/**
 * A scope as the scheduler sees it, by its place in its graph: a root of a root kind, requested under its trigger's key
 * at its instant, standing toward its admission, with the exclusivity key its scopes share when its kind is exclusive,
 * and its kind's runner; or a child, admitted in the call that opened it under its parent.
 */
export type ScopeView =
	| {
			readonly place: "root"
			readonly scope: g.Sha256
			readonly kind: string
			readonly key: string
			readonly at: Instant
			readonly admission: Admission
			readonly exclusive: Option.Option<g.Sha256>
			readonly runner: RootRunner
	  }
	| {
			readonly place: "child"
			readonly scope: g.Sha256
			readonly kind: string
			readonly parent: g.Sha256
	  }

/** A root scope as the scheduler sees it. */
export type RootView = Extract<ScopeView, { readonly place: "root" }>

/** A scope's parent: a child's, and none for a root. */
export const parentOf = (view: ScopeView): Option.Option<g.Sha256> =>
	view.place === "child" ? Option.some(view.parent) : Option.none()

/** A seat: a resource, and one of its seats, `0 … seats − 1`. */
export interface SeatAt {
	readonly resource: string
	readonly seat: bigint
}

/** A seat's live hold: the claim that holds it, an attempt that has neither ended nor held its step's result, and its lease. */
export interface HoldRow extends SeatAt, AttemptOf {
	readonly until: Instant
}

/** An exclusivity seat: a root kind and the exclusivity key its scopes share. */
export interface ExclusiveAt {
	readonly kind: string
	readonly key: g.Sha256
}

/** An exclusivity seat's turn, as a seat's. */
export interface ExclusiveTurn extends ExclusiveAt {
	readonly turn: bigint
}

/**
 * An exclusivity seat's turn and the scope that took it, with that root's request instant, where the seat's queue
 * resumes once the turn is given back.
 */
export interface ExclusiveRow extends ExclusiveTurn {
	readonly scope: g.Sha256
	readonly at: Instant
}

/** A pause's turn: a resource, a pause handle or a root kind, paused at a turn until that turn is resumed. */
export interface PauseRow {
	readonly target: string
	readonly turn: bigint
}

/**
 * A pause or a resume named a target that is no resource, pause handle or root kind of its flow: the flow's coordinator
 * role refuses the name before it reads or writes anything, since a pause of it would hold nothing paused and a resume
 * of it would leave the target the operator meant paused.
 */
export class UnknownPauseTarget extends Data.TaggedError("UnknownPauseTarget")<{
	readonly flow: string
	readonly target: string
}> {}

/**
 * Everything the scheduler reads, for the relay's and the census's eligibility, in one statement of den's role and so
 * one snapshot of the database: the pending steps, each with its first due instant, and their claims, retries and fenced
 * attempts;
 * the live scopes (requested, or admitted with an unfinished finish); the coordination group's live holds, exclusivity
 * seats and paused targets; and the flows a precondition names that hold a pending step. Read apart, a seat taken by a
 * root requested after the scopes were read would show held by a scope no longer live, and the census would give it
 * back while its root runs.
 */
export interface Snapshot<R> {
	readonly steps: ReadonlyArray<{
		readonly step: g.Sha256
		readonly root: g.Sha256
		readonly runner: StepRunner<R>
		readonly scope: g.Sha256
		readonly due: Instant
	}>
	readonly claims: ReadonlyArray<{
		readonly step: g.Sha256
		readonly attempt: bigint
		readonly until: Instant
	}>
	readonly retries: ReadonlyArray<RetryRow>
	readonly fenced: ReadonlyArray<FencedRow>
	readonly scopes: ReadonlyArray<ScopeView>
	readonly holds: ReadonlyArray<HoldRow>
	readonly exclusives: ReadonlyArray<ExclusiveRow>
	readonly paused: ReadonlyArray<string>
	readonly busy: ReadonlyArray<string>
	/** The pending steps that wait on a fact they await, some awaited row missing. */
	readonly awaiting: ReadonlyArray<g.Sha256>
}

/**
 * den's coordinator role: the seat module's calls, each certified READ COMMITTED. An exclusivity seat and a pause are
 * each a chain of turns, inserted and never deleted: a read of a seat's latest turn and of whether a turn was given
 * back, a read of the live turns, a take of turns, and an end of turns. A step's seats are its claim's, written and given back by den's role.
 */
export interface Coordination {
	/** An exclusivity seat's latest turn, none before its first: one probe of the seat's chain. */
	readonly seatTurn: (
		seat: ExclusiveAt
	) => Effect.Effect<Option.Option<ExclusiveRow>, Settled, gRuntime.CallDeadline>
	/** Whether an exclusivity seat's turn was given back: one probe of its key. */
	readonly released: (turn: ExclusiveTurn) => Effect.Effect<boolean, Settled, gRuntime.CallDeadline>
	readonly exclusives: Effect.Effect<ReadonlyArray<ExclusiveRow>, Settled, gRuntime.CallDeadline>
	readonly paused: Effect.Effect<ReadonlyArray<PauseRow>, Settled, gRuntime.CallDeadline>
	readonly holdExclusive: (row: ExclusiveRow) => Effect.Effect<void, Settled, gRuntime.CallDeadline>
	/** Whether a take of an exclusivity seat was refused because another took its turn first: its key, by its name. */
	readonly exclusiveTaken: (error: Settled) => boolean
	readonly releaseExclusive: (
		rows: ReadonlyArray<ExclusiveTurn>
	) => Effect.Effect<void, Settled, gRuntime.CallDeadline>
	/**
	 * Pauses a resource, a pause handle or a root kind by its name (seats.ts pauseIn over the flow's chains of pauses),
	 * refused when the name is no target of the flow's.
	 */
	readonly pause: (
		target: string
	) => Effect.Effect<void, Settled | UnknownPauseTarget, gRuntime.CallDeadline>
	/**
	 * Resumes a resource, a pause handle or a root kind by its name (seats.ts resumeIn), refused when the name is no
	 * target of the flow's.
	 */
	readonly resume: (
		target: string
	) => Effect.Effect<void, Settled | UnknownPauseTarget, gRuntime.CallDeadline>
}

/**
 * A turn's first reading: the database's instant, and the deployment its environment serves with the instant of the
 * promotion that made it the one, none before any.
 */
export interface Reading {
	readonly now: Instant
	readonly serving: Option.Option<{ readonly deployment: string; readonly at: Instant }>
}

/**
 * A flow's ledger: its name (the prefix its lowered relations carry), its declared kinds, the database's instant,
 * reads by key, the claim and the endings every kind shares, the scheduler's snapshot, the coordinator role, and each
 * kind's runner. R is what the flow's bodies require, and F its name, one of its app's roster.
 */
export interface Ledger<R, F extends string> {
	readonly flow: F
	/**
	 * Whether a refusal is a race a turn lost: the step's Result or Held already held by another attempt's commit, the
	 * attempt before this one never claimed (a stale or forged wake), or an admission whose rows another admitter already
	 * wrote, each read by the name the flow's fragment declares for its law (bind.ts refusedOf, lower/fragment.ts
	 * Lowered `lost`). A claim at this attempt by another holder refuses nothing: Claim races its key, and the claim
	 * reports the holder it met.
	 */
	readonly lost: (error: Settled) => boolean
	/** Whether a claim was refused because another live hold holds one of its seats: the live holds' key, by its name. */
	readonly seatTaken: (error: Settled) => boolean
	/**
	 * The database's instant, a clocked read of `transaction_timestamp()` in milliseconds, one reading per call: every
	 * lease, due instant and window is judged at a reading of it, and a claim's lease and a retry's due instant are
	 * stamped from one, so no host's clock judges anything.
	 */
	readonly now: Effect.Effect<Instant, Settled, gRuntime.CallDeadline>
	/**
	 * Whether the deployment's commits' login is let in: one cheap read under it, which authenticates a session and
	 * runs no body, so the census rings a fenced attempt's step again only once it succeeds.
	 */
	readonly authenticated: Effect.Effect<void, Settled, gRuntime.CallDeadline>
	/**
	 * The database's instant beside the deployment the environment `environment` serves, its latest promotion's, none
	 * before its first: one clocked read, the reading a turn starts from (turn.ts invoke).
	 */
	readonly reading: (
		environment: EnvironmentName
	) => Effect.Effect<Reading, Settled, gRuntime.CallDeadline>
	/**
	 * The promotion of `host`'s deployment to serve its environment, from the call's reading of the database's clock: the
	 * deploy step's, which replaces the deployment the environment served before. `over` is the latest promotion the
	 * caller read, by its instant, none for an environment it read none of: the promotion writes only where that one is
	 * still the environment's latest, in its one statement, and otherwise writes nothing, since another promotion came
	 * after what the caller decided on.
	 */
	readonly promote: (
		host: {
			readonly environment: EnvironmentName
			readonly deployment: DeploymentId
		},
		over: Option.Option<Instant>
	) => Effect.Effect<void, Settled, gRuntime.CallDeadline>
	readonly stepOf: (
		at: StepKey
	) => Effect.Effect<Option.Option<Located<R>>, Settled, gRuntime.CallDeadline>
	readonly resultOf: (
		at: StepKey
	) => Effect.Effect<Option.Option<Outcome>, Settled, gRuntime.CallDeadline>
	readonly heldOf: (
		at: StepKey
	) => Effect.Effect<Option.Option<bigint>, Settled, gRuntime.CallDeadline>
	readonly claimsOf: (
		at: StepKey
	) => Effect.Effect<ReadonlyArray<ClaimRow>, Settled, gRuntime.CallDeadline>
	readonly retriesOf: (
		at: StepKey
	) => Effect.Effect<ReadonlyArray<RetryRow>, Settled, gRuntime.CallDeadline>
	readonly fencedOf: (
		at: StepKey
	) => Effect.Effect<ReadonlyArray<FencedRow>, Settled, gRuntime.CallDeadline>
	readonly scopeOf: (
		at: ScopeKey
	) => Effect.Effect<Option.Option<ScopeView>, Settled, gRuntime.CallDeadline>
	/** Whether some child of a scope, a step but its finish or a child scope, has not ended. */
	readonly unended: (at: ScopeKey) => Effect.Effect<boolean, Settled, gRuntime.CallDeadline>
	/** Whether a scope's finish has its result. */
	readonly finished: (at: ScopeKey) => Effect.Effect<boolean, Settled, gRuntime.CallDeadline>
	/** The flows this flow's preconditions name that hold a pending step, in one statement. */
	readonly busy: Effect.Effect<ReadonlyArray<string>, Settled, gRuntime.CallDeadline>
	/** The app's relations the flow's step kinds await a fact of: a commit that writes one asks `ready`. */
	readonly awaits: ReadonlyArray<string>
	/** Whether a step waits on a fact it awaits: some awaited row does not exist. */
	readonly awaiting: (at: StepKey) => Effect.Effect<boolean, Settled, gRuntime.CallDeadline>
	/**
	 * The steps a fact's arrival made ready, in one statement: the steps of kinds that await, with no result and no claim,
	 * whose every awaited row exists.
	 */
	readonly ready: Effect.Effect<ReadonlyArray<StepKey>, Settled, gRuntime.CallDeadline>
	/**
	 * Claims a step's next attempt with the seats it takes, one write: the attempt the database stamped, read back from
	 * the write. The ends of the lapsed attempts of its step and of its seats' holders are recorded in it, so a seat a
	 * lapsed claim held is free in the write that takes it. Refused whole when another claim of the step stands
	 * unended (the claim's law of its predecessor's end) or another live hold holds one of its seats (the live holds' key).
	 */
	readonly claim: (claim: Rooted<ClaimOf>) => Effect.Effect<bigint, Settled, gRuntime.CallDeadline>
	/** The live holds of the flow's seats, each with its claim and its claim's lease. */
	readonly holds: Effect.Effect<ReadonlyArray<HoldRow>, Settled, gRuntime.CallDeadline>
	readonly retry: (
		retry: Rooted<RetryOf>
	) => Effect.Effect<gRuntime.WriteOutcome<unknown, string>, Settled, gRuntime.CallDeadline>
	readonly fence: (
		fenced: Rooted<FencedRow>
	) => Effect.Effect<gRuntime.WriteOutcome<unknown, string>, Settled, gRuntime.CallDeadline>
	readonly refuse: (
		at: StepAt,
		law: string
	) => Effect.Effect<gRuntime.WriteOutcome<unknown, string>, Settled, gRuntime.CallDeadline>
	readonly exhaust: (
		at: StepAt
	) => Effect.Effect<gRuntime.WriteOutcome<unknown, string>, Settled, gRuntime.CallDeadline>
	/** Records a root not admitted because another live root of its kind, `by`, holds its exclusivity seat. */
	readonly skip: (
		scope: g.Sha256,
		by: g.Sha256
	) => Effect.Effect<gRuntime.WriteOutcome<unknown, string>, Settled, gRuntime.CallDeadline>
	/**
	 * The head of an exclusivity seat's queue from the instant `from`: its first requested root, by request instant then
	 * root key, at or after `from`, none when no root waits there. One probe of the seat's key rows by instant.
	 */
	readonly queueHead: (seat: {
		readonly key: g.Sha256
		readonly from: Instant
	}) => Effect.Effect<
		Option.Option<{ readonly scope: g.Sha256; readonly at: Instant }>,
		Settled,
		gRuntime.CallDeadline
	>
	/**
	 * The roots whose graphs have ended (a finish with its result, or recorded skipped) and are not yet retired, a
	 * retirement's candidates.
	 */
	readonly finishedRoots: Effect.Effect<ReadonlyArray<g.Sha256>, Settled, gRuntime.CallDeadline>
	/**
	 * Retires a root's graph, under den's retiring role: every row its graph holds is deleted at its root, its record
	 * stays, and its key never starts a graph again. An app row that references one of its rows refuses it, naming the
	 * relation.
	 */
	readonly retire: (
		root: g.Sha256
	) => Effect.Effect<gRuntime.WriteOutcome<unknown, string>, Settled, gRuntime.CallDeadline>
	readonly snapshot: Effect.Effect<Snapshot<R>, Settled, gRuntime.CallDeadline>
	/**
	 * The relay's watch: one signal per change of the served reads eligibility depends on (pending steps, live scopes,
	 * holds, exclusivity seats, pauses and the flows a precondition names), each through grizzle's live source, and the
	 * CallError that ended one of them.
	 */
	readonly changes: Stream.Stream<Option.Option<gRuntime.CallError>, never, gRuntime.ReadSla>
	readonly coordination: Coordination
	/** The roots a schedule starts: each one's cron, and its request at a scheduled instant. */
	readonly scheduled: ReadonlyArray<{
		readonly kind: string
		readonly cron: Cron.Cron
		readonly request: (at: Instant) => Effect.Effect<unknown, Settled, gRuntime.CallDeadline>
	}>
}

/** What a step kind's body, or a join's finish, requires: R of the Effect it returns. */
export type Needs<K> = K extends {
	readonly body: (input: never, rows: never) => Effect.Effect<unknown, unknown, infer R>
}
	? R
	: K extends {
				readonly finish: {
					readonly body: (input: never, endings: never) => Effect.Effect<unknown, unknown, infer R>
				}
		  }
		? R
		: never

/** What every body and finish of a flow requires: the union of its kinds' Needs. */
export type FlowNeeds<F extends { readonly kinds: ReadonlyArray<unknown> }> = Needs<
	F["kinds"][number]
>
