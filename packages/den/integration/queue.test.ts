import { drain } from "@bjornpagen/den/runtime/drive"
import { finishStep, instantOf } from "@bjornpagen/den/runtime/identity"
import { type Ending, type Served, serve } from "@bjornpagen/den/runtime/turn"
import { FlowName } from "@bjornpagen/den/transport"
import * as g from "@bjornpagen/grizzle"
import { assert } from "@bjornpagen/testing/assert"
import type { Reached } from "@bjornpagen/testing/features"
import { boolean, finite, type Gen } from "@bjornpagen/testing/gen"
import { type Case, property } from "@bjornpagen/testing/property"
import { Array as Arr, Effect, Option, Order, Result } from "effect"
import { buildNumberParser } from "#integration/slice/contracts.ts"
import { ringOnAndDrain } from "#integration/support/run.ts"
import { openLedgers, sliceCase } from "#integration/support/slice.ts"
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
				original: '\t\t\tif (!held && contended === "wait") {',
				replacement: '\t\t\tif (!held && contended === "skip") {',
				why: "A waiting seat behaves as a skipping one: a build requested while another lives is recorded skipped and never runs; the property fails (lane DENRACE)."
			}
		]
	}
)
