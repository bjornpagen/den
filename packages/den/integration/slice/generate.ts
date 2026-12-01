import type { AnyFlow } from "@bjornpagen/den/algebra/flow"
import { type AppFlow, generate } from "@bjornpagen/den/lower/generate"
import * as NodeRuntime from "@effect/platform-node/NodeRuntime"
import * as NodeServices from "@effect/platform-node/NodeServices"
import { Effect } from "effect"
import {
	assign,
	chain,
	clock,
	fan,
	retry,
	review,
	sync,
	writeback
} from "#integration/slice/flows.ts"
import * as slicesReads from "#integration/slice/reads.ts"
import * as sliceRelations from "#integration/slice/relations.ts"

/** `den generate` for the slice: each flow's fragment, programs and binding, and the app's roster, into generated/. */
const placement = (name: string) => ({
	roster: "#integration/slice/generated/roster.ts",
	fragment: `#integration/slice/generated/${name}.fragment.ts`,
	programs: `#integration/slice/generated/${name}.programs.ts`,
	relations: "#integration/slice/relations.ts",
	schema: { from: "#integration/slice/app.ts", name: "App" },
	writer: { from: "#integration/slice/roles.ts", name: "Loader" },
	flow: { from: "#integration/slice/flows.ts", name },
	reads: { from: "#integration/slice/reads.ts", exports: slicesReads },
	contracts: { from: "#integration/slice/relations.ts", exports: sliceRelations }
})

const files = (name: string) => ({
	fragment: `${name}.fragment.ts`,
	programs: `${name}.programs.ts`,
	binding: `${name}.binding.ts`
})

const directory = `${import.meta.dirname}/generated`

/** The slice's flow, its modules named by `name`. */
const appFlow = (flow: AnyFlow, name: string): AppFlow => ({
	flow,
	place: placement(name),
	directory,
	files: files(name)
})

if (import.meta.main) {
	NodeRuntime.runMain(
		generate(
			[
				appFlow(chain, "chain"),
				appFlow(fan, "fan"),
				appFlow(sync, "sync"),
				appFlow(retry, "retry"),
				appFlow(assign, "assign"),
				appFlow(review, "review"),
				appFlow(writeback, "writeback"),
				appFlow(clock, "clock")
			],
			`${directory}/roster.ts`
		).pipe(Effect.provide(NodeServices.layer))
	)
}
