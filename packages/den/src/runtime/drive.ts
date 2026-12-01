import { Array as Arr, Duration, Effect, Option, Ref, Schema } from "effect"
import { now } from "#runtime/clock.ts"
import { invocationBudgetMillis } from "#runtime/turn.ts"
import { type Ending, invoke, type Ledgers } from "#runtime/turn.ts"
import {
	type Host,
	InProcess,
	rosterWakeSchema,
	type Transport,
	wakeOf,
	wireOf
} from "#transport.ts"

/**
 * The in-process driver: delivers every wake the in-process transport holds whose delay has passed on the caller's
 * clock, one invocation each, until none is left that is due, so a flow runs to its end without Vercel. A wake held for
 * later stays held until the clock reaches it. Each delivery is acknowledged whatever its ending. A delivery is read as a
 * wire's consumer reads it, by the app's roster (rosterWakeSchema): the in-process list holds what the app's own ledgers
 * rang, so a delivery off its roster is a defect.
 */
export const drain = <R, F extends string>(
	ledgers: Ledgers<R, F>
): Effect.Effect<ReadonlyArray<Ending<F>>, never, R | Transport | InProcess | Host> =>
	Effect.gen(function* () {
		const { held } = yield* InProcess
		const budget = Duration.millis(invocationBudgetMillis)
		const decode = Schema.decodeUnknownEffect(rosterWakeSchema(ledgers.roster))
		const deliver = (
			done: ReadonlyArray<Ending<F>>
		): Effect.Effect<ReadonlyArray<Ending<F>>, never, R | Transport | InProcess | Host> =>
			Effect.gen(function* () {
				const at = yield* now
				const list = yield* Ref.get(held)
				const due = Arr.findFirst(
					Arr.map(list, (h, index) => ({ h, index })),
					({ h }) => h.at <= Number(at)
				)
				if (Option.isNone(due)) {
					return done
				}
				const wake = yield* Effect.orDie(
					Effect.flatMap(decode(wireOf(due.value.h.wake)), (wire) =>
						Effect.fromResult(wakeOf(wire))
					)
				)
				yield* Ref.set(held, Arr.remove(list, due.value.index))
				const endings = yield* invoke(ledgers, wake, budget)
				return yield* deliver([...done, ...endings])
			})
		return yield* deliver([])
	})
