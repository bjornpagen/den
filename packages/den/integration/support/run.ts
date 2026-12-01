import { now } from "@bjornpagen/den/runtime/clock"
import { drain } from "@bjornpagen/den/runtime/drive"
import { admissionOf, type Requested } from "@bjornpagen/den/runtime/request"
import type { Ledgers, Served } from "@bjornpagen/den/runtime/turn"
import { Transport } from "@bjornpagen/den/transport"
import type { Host, InProcess } from "@bjornpagen/den/transport"
import { Array as Arr, Effect } from "effect"

/**
 * How a suite runs what it requested: it rings the roots' admissions as the write that requested them does once it has
 * committed (runtime/request.ts), and drains the in-process transport until no wake is due. The census that write
 * rings beside them is left out: a suite's census is its own, rung where it means to tick.
 */
export const ringAndDrain = <R, F extends string>(
	ledgers: Ledgers<R, F>,
	requested: ReadonlyArray<Requested<F>>
) =>
	Effect.andThen(
		Effect.flatMap(Transport, (transport) => transport.send(Arr.map(requested, admissionOf))),
		drain(ledgers)
	) satisfies Effect.Effect<unknown, never, R | Transport | InProcess | Host>

/** Rings what a turn served by hand would have rung on, as its own continuation would, then drains. */
export const ringOnAndDrain = <R, F extends string>(ledgers: Ledgers<R, F>, served: Served<F>) =>
	Effect.gen(function* () {
		const transport = yield* Transport
		const at = yield* now
		yield* transport.send(
			Arr.map(served.onward, (o) => ({
				...o,
				cause: { _tag: "Turn", by: served.ending.wake, at: Number(at) } as const
			}))
		)
		return yield* drain(ledgers)
	}) satisfies Effect.Effect<unknown, never, R | Transport | InProcess | Host>
