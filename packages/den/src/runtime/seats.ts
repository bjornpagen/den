import * as g from "@bjornpagen/grizzle"
import { Array as Arr, Effect, Option } from "effect"
import type { Contended, Resource } from "#algebra/kinds.ts"
import { type Instant, instantOf } from "#runtime/identity.ts"
import type {
	ExclusiveAt,
	ExclusiveRow,
	ExclusiveTurn,
	HoldRow,
	Ledger,
	RootView,
	ScopeKey,
	ScopeView,
	SeatAt
} from "#runtime/ledger.ts"
import { refusedLaws, refusedOnKey } from "#runtime/ledger.ts"
import type { Settled } from "#runtime/settled.ts"

/**
 * The seat module. A step's seats are its claim's: a claim's one write holds them, each a member of the claim carrying
 * its step and attempt, so a lost claim holds none, and a seat is given back by the fact that ends its claim's attempt (a
 * retry, a fence, a result, or its lapse), so a turn gives nothing back. A seat holds at most one live hold, the live
 * holds' key, and each live hold sits below its resource's count; a claim that takes a seat another live hold holds is
 * refused whole on that key, and the turn picks its seats again from a fresh read. An exclusivity seat and a pause are
 * chains of turns, inserted and never deleted, so den's coordinator role certifies READ COMMITTED.
 *
 * No chain here races: a take of several turns must win all or none, which one call refused whole on any turn another
 * holder took first gives, and a raced insert would not (it can win one turn and meet another); and a raced insert at a
 * turn a stale read chose meets that turn's old row, which says nothing of who holds the seat now. A refusal on a turn's
 * key and a fresh read do.
 */

/** A chain's next turn: one past its latest, or its first, 0, when it has none. */
const nextTurn = (latest: Option.Option<bigint>): bigint =>
	Option.match(latest, { onNone: () => 0n, onSome: (turn) => turn + 1n })

/** The seat numbers `0 … count − 1`, none for a count of 0. */
const seatsOf = (count: number): ReadonlyArray<bigint> =>
	Array.from({ length: count }, (_, seat) => BigInt(seat))

/** A seat a claim takes, and the live hold whose lease lapsed there, if one did, whose end the claim's write records. */
interface Taken {
	readonly seat: SeatAt
	readonly lapsed: Option.Option<HoldRow>
}

/**
 * The seats a claim takes at `now`, one of each of `resources`, each the lowest with no live hold or whose live hold's
 * lease lapsed (its `until` before `now`), with the lapsed holds; none when some resource has no such seat.
 */
export const seatsFor = (
	resources: ReadonlyArray<Resource>,
	live: ReadonlyArray<HoldRow>,
	now: Instant
): Option.Option<{
	readonly seats: ReadonlyArray<SeatAt>
	readonly lapsed: ReadonlyArray<HoldRow>
}> =>
	Option.map(
		Option.all(
			Arr.map(resources, (resource) =>
				Arr.findFirst(seatsOf(resource.seats), (seat): Option.Option<Taken> => {
					const held = Arr.findFirst(live, (h) => h.resource === resource.name && h.seat === seat)
					return Option.match(held, {
						onNone: () =>
							Option.some({ seat: { resource: resource.name, seat }, lapsed: Option.none() }),
						onSome: (h) =>
							h.until < now
								? Option.some({ seat: { resource: resource.name, seat }, lapsed: Option.some(h) })
								: Option.none()
					})
				})
			)
		),
		(taken) => ({
			seats: Arr.map(taken, (t) => t.seat),
			lapsed: Arr.flatMap(taken, (t) => Option.toArray(t.lapsed))
		})
	)

/** Whether a claim was refused because another live hold holds one of its seats: the live holds' key. */
export const seatTaken = (flow: string, error: Settled): boolean =>
	error._tag === "refused" &&
	Arr.some(refusedLaws(error.refused), ({ law }) => {
		const own = law.kind === "above" ? law.law : law
		return own.kind === "key" && own.side.relation === `${flow}Live`
	})

/** How a take of an exclusivity seat ended: `held`, a live turn of the taker's holds it; or `taken`, another's does. */
export type Seated =
	| { readonly kind: "held" }
	| { readonly kind: "taken"; readonly by: ExclusiveRow }

/**
 * Takes the exclusivity seat `(kind, key)` for `scope`, a root requested at `at`: held when a live turn of `scope`'s
 * holds it, from this call or an earlier one, taken when another scope's live turn does. The seat's latest turn is
 * live while it is not given back; a free seat is taken at its next turn. A turn another scope took first refuses the
 * take on its key, and the seat is judged again from a fresh read. Each read is one probe of the seat's own chain.
 */
export const holdExclusive = <R>(
	ledger: Ledger<R, string>,
	seat: ExclusiveAt & { readonly scope: g.Sha256; readonly at: Instant }
): Effect.Effect<Seated, Settled> =>
	Effect.gen(function* () {
		const latest = yield* ledger.coordination.seatTurn(seat)
		if (Option.isSome(latest) && !(yield* ledger.coordination.released(latest.value))) {
			return g.Sha256.equals(latest.value.scope, seat.scope)
				? { kind: "held" as const }
				: { kind: "taken" as const, by: latest.value }
		}
		const turn = latest.pipe(
			Option.map((t) => t.turn),
			nextTurn
		)
		return yield* ledger.coordination
			.holdExclusive({ kind: seat.kind, key: seat.key, turn, scope: seat.scope, at: seat.at })
			.pipe(
				Effect.as<Seated>({ kind: "held" }),
				Effect.catchIf(
					(error: Settled) => refusedOnKey(error, [`${ledger.flow}Exclusive`]),
					() => holdExclusive(ledger, seat)
				)
			)
	})

/**
 * Where an exclusivity seat's queue resumes after its latest turn: that turn's holder's request instant, since every
 * root requested before it was admitted before it; the epoch, every instant, before the seat's first turn.
 */
export const queueFrom = (latest: Option.Option<ExclusiveRow>): Instant =>
	Option.match(latest, { onNone: () => instantOf(0), onSome: (turn) => turn.at })

/**
 * The head of the queue of the seat `(kind, key)`, the root its admission lets in next: the seat's latest turn, then
 * the first root waiting from its holder's request instant (queueFrom), two probes whatever the seat's history.
 */
export const queueHeadOf = <R>(
	ledger: Ledger<R, string>,
	seat: ExclusiveAt
): Effect.Effect<Option.Option<{ readonly scope: g.Sha256; readonly at: Instant }>, Settled> =>
	Effect.flatMap(ledger.coordination.seatTurn(seat), (latest) =>
		ledger.queueHead({ key: seat.key, from: queueFrom(latest) })
	)

/** A root's exclusivity seat as its admission meets it: the key its scopes share and how it meets the seat held. */
export interface ContendedSeat {
	readonly key: g.Sha256
	readonly contended: Contended
}

/** The seat a root contends for, none for a root of a shared kind. */
export const contendedSeat = (view: RootView): Option.Option<ContendedSeat> => {
	const declared = view.runner.exclusive
	return declared.kind === "exclusive"
		? Option.map(view.exclusive, (key) => ({ key, contended: declared.contended }))
		: Option.none()
}

/**
 * Whether another requested root of `view`'s kind stands ahead of it in the queue of the seat `key`: requested at an
 * earlier instant, or at the same instant under a lower scope key, so every reader of one set of scopes picks the same
 * head.
 */
export const queuedBehind = (
	view: RootView,
	key: g.Sha256,
	scopes: ReadonlyArray<ScopeView>
): boolean =>
	Arr.some(
		scopes,
		(s) =>
			s.place === "root" &&
			s.admission === "requested" &&
			s.kind === view.kind &&
			Option.exists(s.exclusive, (k) => g.Sha256.equals(k, key)) &&
			(s.at < view.at || (s.at === view.at && g.Sha256.toHex(s.scope) < g.Sha256.toHex(view.scope)))
	)

/** Whether a live scope other than `scope` holds the exclusivity seat `(kind, key)` among `exclusives`. */
export const heldByAnother = (
	exclusives: ReadonlyArray<ExclusiveRow>,
	seat: { readonly kind: string; readonly key: g.Sha256; readonly scope: g.Sha256 },
	live: (scope: g.Sha256) => boolean
): boolean =>
	Arr.some(
		exclusives,
		(e) =>
			e.kind === seat.kind &&
			g.Sha256.equals(e.key, seat.key) &&
			!g.Sha256.equals(e.scope, seat.scope) &&
			live(e.scope)
	)

/** Releases the live turns of exclusivity seats whose scopes finished. */
export const releaseExclusive = <R>(
	ledger: Ledger<R, string>,
	rows: ReadonlyArray<ExclusiveTurn>
): Effect.Effect<void> =>
	Arr.isReadonlyArrayEmpty(rows)
		? Effect.void
		: ledger.coordination.releaseExclusive(rows).pipe(Effect.ignore)

/**
 * The live exclusivity seat a finished scope holds, if it holds one: a root's own seat, whose key its view names, held
 * while the seat's latest turn is the root's and not given back. Its reads are the root's view and two probes of its
 * own seat's chain, whatever other seats live; a child scope holds none.
 */
export const exclusiveOf = <R>(
	ledger: Ledger<R, string>,
	at: ScopeKey
): Effect.Effect<ReadonlyArray<ExclusiveRow>, Settled> =>
	Effect.flatMap(ledger.scopeOf(at), (viewed) =>
		viewed.pipe(
			Option.flatMap((view) =>
				view.place === "root"
					? Option.map(view.exclusive, (key) => ({ kind: view.kind, key }))
					: Option.none()
			),
			Option.match({
				onNone: () => Effect.succeed([]),
				onSome: (seat) =>
					Effect.flatMap(ledger.coordination.seatTurn(seat), (latest) =>
						latest.pipe(
							Option.filter((turn) => g.Sha256.equals(turn.scope, at.scope)),
							Option.match({
								onNone: () => Effect.succeed([]),
								onSome: (turn) =>
									Effect.map(ledger.coordination.released(turn), (released) =>
										released ? [] : [turn]
									)
							})
						)
					)
			})
		)
	)

/**
 * A flow's chains of pauses over its own targets T, its Pausable roster's handles, as its binding reads and writes them
 * once it has parsed a target's name (Coordination's pause and resume): each target's latest turn, its live turns, a
 * pause's turn taken and a live turn resumed.
 */
export interface PauseChains<T extends string> {
	readonly flow: string
	readonly turns: Effect.Effect<ReadonlyArray<PauseOf<T>>, Settled>
	readonly live: Effect.Effect<ReadonlyArray<PauseOf<T>>, Settled>
	readonly pause: (row: PauseOf<T>) => Effect.Effect<void, Settled>
	readonly resume: (row: PauseOf<T>) => Effect.Effect<void, Settled>
}

/** A pause's turn of a target T of the flow's. */
interface PauseOf<T extends string> {
	readonly target: T
	readonly turn: bigint
}

/**
 * Pauses a resource, a pause handle or a root kind: nothing that touches it is eligible until it is resumed. A target
 * already paused stays paused at its live turn; another target's pause is taken at its next turn, and a turn another
 * pauser took first is judged again from a fresh read.
 */
export const pauseIn =
	<T extends string>(chains: PauseChains<T>) =>
	(target: T): Effect.Effect<void, Settled> =>
		Effect.gen(function* () {
			const live = yield* chains.live
			if (Arr.some(live, (row) => row.target === target)) {
				return
			}
			const turns = yield* chains.turns
			const turn = Arr.findFirst(turns, (t) => t.target === target).pipe(
				Option.map((t) => t.turn),
				nextTurn
			)
			yield* chains.pause({ target, turn }).pipe(
				Effect.catchIf(
					(error: Settled) => refusedOnKey(error, [`${chains.flow}Paused`]),
					() => pauseIn(chains)(target)
				)
			)
		})

/**
 * Resumes a paused resource, pause handle or root kind: its live pause's turn resumed, nothing for a target not paused.
 */
export const resumeIn =
	<T extends string>(chains: PauseChains<T>) =>
	(target: T): Effect.Effect<void, Settled> =>
		Effect.flatMap(chains.live, (live) =>
			Effect.forEach(
				Arr.filter(live, (row) => row.target === target),
				(row) => chains.resume(row),
				{ discard: true }
			)
		)
