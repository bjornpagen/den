import { drain } from "@bjornpagen/den/runtime/drive"
import { finishStep, instantOf } from "@bjornpagen/den/runtime/identity"
import { type Ending, type Served, serve } from "@bjornpagen/den/runtime/turn"
import { FlowName } from "@bjornpagen/den/transport"
import * as g from "@bjornpagen/grizzle"
import { assert } from "@bjornpagen/testing/assert"
import type { Reached } from "@bjornpagen/testing/features"
import { boolean, finite, type Gen, int } from "@bjornpagen/testing/gen"
import { type Case, property } from "@bjornpagen/testing/property"
import { Array as Arr, Effect, Option, Order, Ref, Result } from "effect"
import { buildNumberParser } from "#integration/slice/contracts.ts"
import { SyncRootKind } from "#integration/slice/generated/sync.fragment.ts"
import { ringAndDrain, ringOnAndDrain } from "#integration/support/run.ts"
import {
	openLedgers,
	openSyncCoordinator,
	openSyncDen,
	sliceCase
} from "#integration/support/slice.ts"
import { queueFrom } from "#runtime/seats.ts"
import { longestLeaseMillis } from "#runtime/turn.ts"

/**
 * A waiting exclusivity seat, as a serialized queue of batches: the Gold build holds one seat for every build and
 * waits for it (`exclusiveBy(() => "gold", { contended: "wait" })`). A first build is admitted and holds the seat; two
 * more are requested behind it and their admissions served while it lives, one after the other in either order or
 * both at once, each in its own session. Neither is skipped: each waits and rings nothing. Once the first finishes,
 * its finish gives the seat back and rings the queue's head, and the queue drains one build at a time.
 *
 * Oracle (specification): both waiters end waiting on the seat, unskipped, ringing nothing; the drain admits the
 * waiters in their queue's order (request instant, then scope key: request order whenever the instants differ), each
 * build's finish ending before the next build is admitted.
 */

type Feature = "ahead served first" | "behind served first" | "served together" | "request order"

/** How the two waiters' admissions are served: both at once, or one after the other, the queue's head first or last. */
interface Interleaving {
	readonly together: boolean
	readonly aheadFirst: boolean
}

const interleavings: Gen<Interleaving> = (source) => ({
	together: source.draw(boolean),
	aheadFirst: source.draw(boolean)
})

/** A waiter in its seat's queue: its scope, its request instant and its scope key's hex. */
interface Queued {
	readonly scope: g.Sha256
	readonly instant: bigint
	readonly hex: string
}

/** A queue's order: request instant, then scope key. */
const QUEUE: Order.Order<Queued> = Order.combine(
	Order.mapInput(Order.BigInt, (q: Queued) => q.instant),
	Order.mapInput(Order.String, (q: Queued) => q.hex)
)

/** A build's admission or its finish's end, by its scope key's hex, as the drain ends them. */
type Event = { readonly admitted: string } | { readonly finished: string }

/**
 * Admits waiting builds one at a time, in their queue's order.
 *
 * Box: its suite's, every case of it.
 */
export const aWaitingSeatAdmitsItsQueueOneAtATimeInRequestOrder = property.exhaust(
	finite(interleavings),
	{
		box: "a held Gold seat and two builds waiting behind it, their admissions served at once or one after the other in either order",
		needs: { slice: sliceCase },
		situations: [
			"ahead served first",
			"behind served first",
			"served together",
			"request order"
		] satisfies ReadonlyArray<Reached<Feature>>,
		check:
			({ slice }, c: Case<Feature>) =>
			(interleaving) =>
				Effect.flatMap(slice, (services) =>
					Effect.provideContext(
						Effect.gen(function* () {
							const { sync, ledgers } = yield* openLedgers
							const at = yield* sync.ledger.now
							const ends = instantOf(Number(at) + longestLeaseMillis)
							const request = (n: bigint) =>
								sync.request.Gold(`gold-${n}`, {
									build: Result.getOrThrow(buildNumberParser.parse(n))
								})
							const holder = yield* request(1n)
							const ahead = yield* request(2n)
							const behind = yield* request(3n)
							assert.ok(Arr.every([holder, ahead, behind], (r) => r.fresh))
							const admit = (scope: g.Sha256) =>
								serve(ledgers, { _tag: "Admit", flow: FlowName.make("Sync"), scope }, ends)
							const held = yield* admit(holder.scope)
							assert.equal(held.ending.kind, "admitted")
							const servedInOrder = () => {
								if (interleaving.together) {
									c.note("served together")
									return Effect.all([admit(ahead.scope), admit(behind.scope)], {
										concurrency: "unbounded"
									})
								}
								if (interleaving.aheadFirst) {
									c.note("ahead served first")
									return Effect.all([admit(ahead.scope), admit(behind.scope)])
								}
								c.note("behind served first")
								return Effect.map(
									Effect.all([admit(behind.scope), admit(ahead.scope)]),
									([b, a]) => [a, b] as const
								)
							}
							const waiting: ReadonlyArray<Served> = yield* servedInOrder()
							assert.deepEqual(
								Arr.map(waiting, (w) =>
									w.ending.kind === "waiting" ? [w.ending.why, w.onward.length] : [w.ending.kind]
								),
								[
									["exclusive", 0],
									["exclusive", 0]
								]
							)
							const requestedAt = (scope: g.Sha256) =>
								Effect.map(sync.ledger.scopeOf({ root: scope, scope }), (view) =>
									Option.match(view, {
										onNone: () => 0n,
										onSome: (v) => (v.place === "root" ? BigInt(v.at) : 0n)
									})
								)
							const waiters = yield* Effect.forEach([ahead.scope, behind.scope], (scope) =>
								Effect.map(requestedAt(scope), (instant): Queued => ({
									scope,
									instant,
									hex: g.Sha256.toHex(scope)
								}))
							)
							const queue = Arr.sort(waiters, QUEUE)
							const [first, second] = waiters
							if (first !== undefined && second !== undefined && first.instant < second.instant) {
								c.note("request order")
							}
							const endings = yield* ringOnAndDrain(ledgers, held)
							const isBuild = (scope: g.Sha256) =>
								Arr.some([holder, ahead, behind], (r) => g.Sha256.equals(r.scope, scope))
							const events = Arr.flatMap(endings, (e: Ending): ReadonlyArray<Event> => {
								const wake = e.wake
								if (e.kind === "admitted" && wake._tag === "Admit" && isBuild(wake.scope)) {
									return [{ admitted: g.Sha256.toHex(wake.scope) }]
								}
								if (
									e.kind === "done" &&
									wake._tag === "Step" &&
									isBuild(wake.root) &&
									g.Sha256.equals(wake.step, finishStep(wake.root))
								) {
									return [{ finished: g.Sha256.toHex(wake.root) }]
								}
								return []
							})
							assert.deepEqual(events, [
								{ finished: g.Sha256.toHex(holder.scope) },
								...Arr.flatMap(queue, (q): ReadonlyArray<Event> => [
									{ admitted: q.hex },
									{ finished: q.hex }
								])
							])
							const rest = yield* drain(ledgers)
							assert.deepEqual(
								Arr.filter(rest, (e) => e.kind === "admitted"),
								[]
							)
						}),
						services
					)
				),
		oracle: {
			kind: "specification",
			name: "waiters wait unskipped, then are admitted one at a time in their queue's order"
		},
		kept: [],
		kills: [
			{
				file: "packages/den/src/runtime/turn.ts",
				original: '\t\t\tif (seated.kind === "taken" && contended === "wait") {',
				replacement: '\t\t\tif (seated.kind === "taken" && contended === "skip") {',
				why: "A waiting seat behaves as a skipping one: a build requested while another lives is recorded skipped and never runs; the property fails (lane DENRACE)."
			}
		]
	}
)

/** The relation a plan node reads, as a table or through an index of it, where it reads one. */
const relationOf = (
	on:
		| { readonly kind: "none" | "function" }
		| { readonly kind: "relation" | "index"; readonly relation: string }
): Option.Option<string> =>
	on.kind === "relation" || on.kind === "index" ? Option.some(on.relation) : Option.none()

/** Every node of an executed plan, the root first. */
const nodesOf = <N extends { readonly children: ReadonlyArray<N> }>(plan: N): ReadonlyArray<N> => [
	plan,
	...Arr.flatMap(plan.children, nodesOf)
]

/**
 * A seat's queue head reads its key rows from its latest holder on alone: whatever the seat's history (one to three
 * builds that ran and finished before), the head of a held seat with two builds waiting behind it is read by one probe
 * of the key rows' (seat, instant) range from the holder's request instant (queueFrom over the seat's latest turn),
 * which visits the holder's row and the head's, never an earlier build's. The bound: the probe's range opens at the
 * holder, so it visits the holder and the head, 2 rows, each judged once against the admitted roots (the plan's
 * probes of SyncAdmitted, one loop a visited row); the history's rows lie before it.
 *
 * Oracle (specification): the head is the first waiter, and the read visits exactly 2 key rows, the holder's and the
 * head's, for every history.
 *
 * Box: its suite's, every case of it.
 */
export const aQueueHeadReadsTheSeatsKeyRowsFromItsLatestHolderOnAlone = property.exhaust(
	finite(int(1, 3)),
	{
		box: "one to three Gold builds run to their end, then a held seat with two builds waiting behind it",
		needs: { slice: sliceCase },
		situations: ["one build before", "several builds before"] satisfies ReadonlyArray<
			Reached<"one build before" | "several builds before">
		>,
		check:
			({ slice }, c: Case<"one build before" | "several builds before">) =>
			(history) =>
				Effect.flatMap(slice, (services) =>
					Effect.provideContext(
						Effect.gen(function* () {
							c.note(history === 1 ? "one build before" : "several builds before")
							const { sync, ledgers } = yield* openLedgers
							const den = yield* openSyncDen
							const at = yield* sync.ledger.now
							const ends = instantOf(Number(at) + longestLeaseMillis)
							const request = (n: number) =>
								sync.request.Gold(`gold-${n}`, {
									build: Result.getOrThrow(buildNumberParser.parse(BigInt(n)))
								})
							yield* Effect.forEach(
								Array.from({ length: history }, (_, i) => i + 1),
								(n) => Effect.flatMap(request(n), (r) => ringAndDrain(ledgers, [r])),
								{ discard: true }
							)
							const holder = yield* request(history + 1)
							const ahead = yield* request(history + 2)
							yield* request(history + 3)
							const held = yield* serve(
								ledgers,
								{ _tag: "Admit", flow: FlowName.make("Sync"), scope: holder.scope },
								ends
							)
							assert.equal(held.ending.kind, "admitted")
							const view = yield* sync.ledger.scopeOf({ root: holder.scope, scope: holder.scope })
							const id = Option.getOrThrow(
								Option.flatMap(view, (v) => (v.place === "root" ? v.exclusive : Option.none()))
							)
							const latest = yield* sync.ledger.coordination.seatTurn({ kind: "Gold", key: id })
							const input = { params: { id, from: queueFrom(latest) }, facts: {} }
							const head = yield* den.workload.syncQueueHead.once(input)
							assert.deepEqual(
								Arr.map([...head], (h) => g.Sha256.toHex(h.root)),
								[g.Sha256.toHex(ahead.scope)]
							)
							const executed = yield* den.workload.syncQueueHead.explainAnalyze(input)
							const nodes = Arr.flatMap(executed, (st) => nodesOf(st.plan))
							const visited = Arr.reduce(
								Arr.filter(nodes, (n) => Option.contains(relationOf(n.on), "SyncAdmitted")),
								0,
								(sum, n) => sum + n.actual.loops
							)
							assert.equal(
								visited,
								2,
								`the head's read visited ${visited} key rows over ${history} builds before, where the holder's and the head's are 2; its nodes: ${Arr.join(
									Arr.map(
										nodes,
										(n) =>
											`${n.node}${Option.match(relationOf(n.on), { onNone: () => "", onSome: (relation) => ` of ${relation}` })} x${n.actual.loops}`
									),
									", "
								)}`
							)
						}),
						services
					)
				),
		oracle: {
			kind: "specification",
			name: "the head is the first waiter, read from the latest holder's key row on, 2 key rows visited"
		},
		kept: [],
		kills: [
			{
				file: "packages/den/src/runtime/seats.ts",
				original: "onSome: (turn) => turn.at",
				replacement: "onSome: () => instantOf(0)",
				why: "A queue's head is read from the epoch, not from its latest holder: its probe returns every earlier build's key row, the history's, and the budget fails (lane DENRACE)."
			}
		]
	}
)

/**
 * A finish gives back its own seat by probes of that seat alone: one to three other syncs hold seats of their own
 * relations, live while the case runs, and a sync of one more relation runs to its end. Its finish reads its root's
 * view, its seat's latest turn and whether that turn was given back, and never every live seat, so its seat is free
 * after it whatever else lives. The bound: one probe of the seat's chain, which visits its one latest turn.
 *
 * Oracle (specification): the drain of the sync reads no live seat but its own (no read of every live seat, one read
 * of its seat's latest turn), its seat's latest turn given back after it, and the latest-turn read visits 1 turn row
 * whatever the other live seats.
 *
 * Box: its suite's, every case of it.
 */
export const aFinishGivesBackItsOwnSeatByProbesOfThatSeatAlone = property.exhaust(
	finite(int(1, 3)),
	{
		box: "one to three syncs holding seats of their own relations, beside one more sync run to its end",
		needs: { slice: sliceCase },
		situations: ["one other seat live", "several other seats live"] satisfies ReadonlyArray<
			Reached<"one other seat live" | "several other seats live">
		>,
		check:
			({ slice }, c: Case<"one other seat live" | "several other seats live">) =>
			(others) =>
				Effect.flatMap(slice, (services) =>
					Effect.provideContext(
						Effect.gen(function* () {
							c.note(others === 1 ? "one other seat live" : "several other seats live")
							const { sync, ledgers } = yield* openLedgers
							const coordinator = yield* openSyncCoordinator
							const at = yield* sync.ledger.now
							const ends = instantOf(Number(at) + longestLeaseMillis)
							const admit = (scope: g.Sha256) =>
								serve(ledgers, { _tag: "Admit", flow: FlowName.make("Sync"), scope }, ends)
							const requestOf = (n: number) =>
								sync.request.SyncRun(`rel-${n}`, { relation: `rel-${n}`, run: BigInt(n) })
							yield* Effect.forEach(
								Array.from({ length: others }, (_, i) => i + 1),
								(n) =>
									Effect.flatMap(requestOf(n), (r) =>
										Effect.map(admit(r.scope), (s) => assert.equal(s.ending.kind, "admitted"))
									),
								{ discard: true }
							)
							const target = yield* requestOf(0)
							const held = yield* admit(target.scope)
							assert.equal(held.ending.kind, "admitted")
							const allSeats = yield* Ref.make(0)
							const seatTurns = yield* Ref.make(0)
							const counted = {
								...sync.ledger.coordination,
								exclusives: Effect.tap(sync.ledger.coordination.exclusives, () =>
									Ref.update(allSeats, (n) => n + 1)
								),
								seatTurn: (seat: Parameters<typeof sync.ledger.coordination.seatTurn>[0]) =>
									Effect.tap(sync.ledger.coordination.seatTurn(seat), () =>
										Ref.update(seatTurns, (n) => n + 1)
									)
							}
							const countedLedgers = Arr.map(ledgers, (ledger) =>
								ledger.flow === sync.ledger.flow ? { ...ledger, coordination: counted } : ledger
							)
							yield* ringOnAndDrain(countedLedgers, held)
							const readAllSeats = yield* Ref.get(allSeats)
							const readSeatTurns = yield* Ref.get(seatTurns)
							assert.deepEqual(
								[readAllSeats, readSeatTurns],
								[0, 1],
								"the finish read no live seat but its own: no read of every live seat, one of its seat's latest turn"
							)
							const view = yield* sync.ledger.scopeOf({ root: target.scope, scope: target.scope })
							const id = Option.getOrThrow(
								Option.flatMap(view, (v) => (v.place === "root" ? v.exclusive : Option.none()))
							)
							const turn = yield* sync.ledger.coordination.seatTurn({ kind: "SyncRun", key: id })
							const latest = Option.getOrThrow(turn)
							const released = yield* sync.ledger.coordination.released(latest)
							assert.ok(released, "its seat given back")
							const kind = Option.getOrThrow(
								Arr.findFirst(SyncRootKind.handles, (handle) => handle === "SyncRun")
							)
							const executed = yield* coordinator.workload.syncSeatTurn.explainAnalyze({
								params: { kind, key: id },
								facts: {}
							})
							const visited = Arr.reduce(
								Arr.filter(
									Arr.flatMap(executed, (st) => nodesOf(st.plan)),
									(n) =>
										Option.contains(relationOf(n.on), "SyncExclusive") &&
										n.node !== "Bitmap Index Scan"
								),
								0,
								(sum, n) => sum + n.actual.rows * n.actual.loops
							)
							assert.equal(
								visited,
								1,
								`the seat's latest-turn read visited ${visited} turn rows beside ${others} other live seats`
							)
						}),
						services
					)
				),
		oracle: {
			kind: "specification",
			name: "a finish reads only its own seat: no read of every live seat, one latest-turn probe visiting 1 row"
		},
		kept: [],
		kills: [
			{
				file: "packages/den/src/runtime/seats.ts",
				original: "\tEffect.flatMap(ledger.scopeOf(at), (viewed) =>",
				replacement:
					"\tEffect.flatMap(Effect.andThen(ledger.coordination.exclusives, ledger.scopeOf(at)), (viewed) =>",
				why: "A finish reads every live seat to find its own, as it did before its seat was read by key; the property fails (lane DENRACE)."
			}
		]
	}
)
