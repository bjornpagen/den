import * as gCompile from "@bjornpagen/grizzle/compile"
import { exhaust } from "@bjornpagen/testing/explore"
import { requiredInSpace } from "@bjornpagen/testing/features"
import { element } from "@bjornpagen/testing/gen"
import { searched } from "@bjornpagen/testing/vitest"
import { testWorkers } from "@bjornpagen/testing/workers"
import * as NodeServices from "@effect/platform-node/NodeServices"
import { layer } from "@effect/vitest"
import { Effect, FileSystem, Formatter, Schema } from "effect"
import { assignDenWorkload } from "#integration/slice/generated/assign.programs.ts"
import { chainDenWorkload } from "#integration/slice/generated/chain.programs.ts"
import { clockDenWorkload } from "#integration/slice/generated/clock.programs.ts"
import { fanDenWorkload } from "#integration/slice/generated/fan.programs.ts"
import { retryDenWorkload } from "#integration/slice/generated/retry.programs.ts"
import { reviewDenWorkload } from "#integration/slice/generated/review.programs.ts"
import { syncDenWorkload } from "#integration/slice/generated/sync.programs.ts"
import { writebackDenWorkload } from "#integration/slice/generated/writeback.programs.ts"
import { Worker } from "#integration/slice/logins.ts"
import { caseHangMillis } from "#test/support/suites.ts"

/**
 * Every program den serves for a flow runs on the den role den prints for it, the request of each derived root den
 * requests among them: the role holds each level a derived read is over as grizzle holds a level whole (lower/print.ts
 * derivedLevels, `g.wholeEntriesOf`), its stored relations, through which a read of a derived relation reads it. The
 * clock's Rechime reads the derived Rung over the slice's base, a level holding derived relations as every level of
 * metis's tower does, and its Hourly reads no relation, over the empty level, of which the role holds nothing.
 *
 * Oracle (specification): grizzle's compile of the slice's worker login under its committed snapshot (compileServed,
 * the compile `grizzle generate` commits), with each flow's den workload in place of the login's own: grizzle refuses a
 * role that holds a derived relation and a program over a level its role does not hold whole. Mutant it kills: the
 * level printed as its record of relations, `...declaredFlow.kinds[i].from.over.relations`, which puts Rung among the
 * clock role's entries, so the role is refused as the slice's modules load.
 */

/** A flow of the slice's roster. */
const Flow = Schema.Literals([
	"Chain",
	"Fan",
	"Sync",
	"Retry",
	"Assign",
	"Review",
	"Writeback",
	"Clock"
])
type Flow = typeof Flow.Type

/** The den workload of each flow of the slice's roster. */
const denWorkloads = {
	Chain: chainDenWorkload,
	Fan: fanDenWorkload,
	Sync: syncDenWorkload,
	Retry: retryDenWorkload,
	Assign: assignDenWorkload,
	Review: reviewDenWorkload,
	Writeback: writebackDenWorkload,
	Clock: clockDenWorkload
} as const satisfies { readonly [F in Flow]: unknown }

/** The slice's committed snapshot, as an import of its JSON yields it. */
const snapshotOf = Effect.gen(function* () {
	const fs = yield* FileSystem.FileSystem
	const text = yield* fs.readFileString(
		`${import.meta.dirname}/../integration/slice/migrations/slice/snapshot.json`
	)
	return yield* Schema.decodeEffect(Schema.fromJsonString(Schema.Unknown))(text)
})

layer(NodeServices.layer)((it) =>
	it.effect(
		"serves every program of a flow's den workload on the den role den prints for it",
		(ctx) =>
			Effect.gen(function* () {
				const snapshot = yield* snapshotOf
				return yield* searched(
					ctx,
					exhaust(
						{
							suite: "den roles",
							generator: element(Flow.literals),
							literal: Formatter.format,
							coverage: requiredInSpace<Flow>(Flow.literals),
							caseHang: caseHangMillis,
							box: "each flow of the slice's roster, the clock's derived roots over a level of derived relations and over the empty level among them",
							oracle: {
								kind: "specification",
								name: "grizzle compiles the worker login's served programs with the flow's den workload"
							},
							concurrency: testWorkers
						},
						(flow, c) =>
							Effect.gen(function* () {
								c.note(flow)
								yield* gCompile.compileServed(Worker, snapshot, [denWorkloads[flow]])
							})
					)
				)
			})
	)
)
