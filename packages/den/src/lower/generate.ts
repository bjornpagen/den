import { Array as Arr, Data, Effect, FileSystem, Path, Stream } from "effect"
import { ChildProcess, ChildProcessSpawner } from "effect/process"
import { type AnyFlow, stepsOf } from "#algebra/flow.ts"
import { Refused } from "#algebra/kinds.ts"
import { lower } from "#lower/fragment.ts"
import {
	contractsOf,
	type Placement,
	printBinding,
	printFragment,
	printPrograms,
	readsExport
} from "#lower/print.ts"

/** The three modules of a flow: its fragment, its programs and its binding. */
export interface Printed {
	readonly fragment: string
	readonly programs: string
	readonly binding: string
}

/**
 * A flow's modules, printed from its lowering. Each step's reads must be the placement's reads module's export of its
 * name, the one value the fragment builds the read's records from and the flow runs, and each consumer's contract a
 * value of the flow holds the placement's contracts module's export of its name, the one the fragment declares its
 * column by: a step whose reads, or a contract input whose contract, are any other value is refused, since no type can
 * say which module a value came from.
 */
export const printed = (flow: AnyFlow, place: Placement): Printed => {
	Arr.forEach(stepsOf(flow.kinds), (step) => {
		if (step.reads.kind === "query" && place.reads.exports[readsExport(step.name)] !== step.reads) {
			throw new Refused({
				declaration: `step ${step.name}`,
				why: `its reads are not ${place.reads.from}'s export ${readsExport(step.name)}, which den's fragment builds its records from`
			})
		}
	})
	const lowered = lower(flow)
	Arr.forEach(contractsOf(lowered), (contract) => {
		if (place.contracts.exports[contract.name] !== contract) {
			throw new Refused({
				declaration: `contract ${contract.name}`,
				why: `it is not ${place.contracts.from}'s export ${contract.name}, which den's fragment declares its column by`
			})
		}
	})
	return {
		fragment: printFragment(lowered, place),
		programs: printPrograms(lowered, place),
		binding: printBinding(lowered, place)
	}
}

/** A module the repository's formatter could not format, or whose formatting returned to an earlier text unsettled. */
export class Unformatted extends Data.TaggedError("Unformatted")<{
	readonly file: string
	readonly why: string
}> {}

/**
 * A module as the repository's formatter leaves it: `oxfmt`, the one on the PATH the repository's scripts run under,
 * over the text as the file `file`, which finds the configuration that governs that path, again until a pass changes
 * nothing. oxfmt's first pass over a fresh print is not always its fixed point (a member chain it breaks, its next pass
 * joins), and the committed text, which `oxfmt --check` holds, is the fixed point. A pass that fails, or returns to a
 * text an earlier pass gave without settling, is refused.
 */
const formatted = (
	file: string,
	text: string
): Effect.Effect<string, Unformatted, ChildProcessSpawner.ChildProcessSpawner> =>
	Effect.gen(function* () {
		const spawner = yield* ChildProcessSpawner.ChildProcessSpawner
		const pass = (source: string) =>
			Effect.scoped(
				Effect.flatMap(
					spawner.spawn(
						ChildProcess.make("oxfmt", [`--stdin-filepath=${file}`], {
							stdin: Stream.encodeText(Stream.make(source))
						})
					),
					(handle) =>
						Effect.all([Stream.mkString(Stream.decodeText(handle.stdout)), handle.exitCode], {
							concurrency: "unbounded"
						})
				)
			).pipe(Effect.mapError((error) => new Unformatted({ file, why: String(error) })))
		const settle = (
			earlier: ReadonlyArray<string>,
			source: string
		): Effect.Effect<string, Unformatted> =>
			Effect.flatMap(pass(source), ([next, exitCode]) => {
				if (exitCode !== 0) {
					return Effect.fail(new Unformatted({ file, why: `oxfmt exited with ${exitCode}` }))
				}
				if (next === source) {
					return Effect.succeed(next)
				}
				if (Arr.contains(earlier, next)) {
					return Effect.fail(
						new Unformatted({ file, why: "oxfmt returned to an earlier text without settling" })
					)
				}
				return settle([...earlier, source], next)
			})
		return yield* settle([], text)
	})

/**
 * `den generate`: writes a flow's three modules into `directory` under the file names `files` gives, each as the
 * repository's formatter leaves it (formatted), so a run reproduces the committed text byte for byte.
 */
export const generate = (
	flow: AnyFlow,
	directory: string,
	place: Placement,
	files: { readonly fragment: string; readonly programs: string; readonly binding: string }
) =>
	Effect.gen(function* () {
		const fs = yield* FileSystem.FileSystem
		const path = yield* Path.Path
		const modules = printed(flow, place)
		yield* Effect.forEach(
			[
				[files.fragment, modules.fragment],
				[files.programs, modules.programs],
				[files.binding, modules.binding]
			] as const,
			([name, text]) => {
				const file = path.join(directory, name)
				return Effect.flatMap(formatted(file, text), (code) => fs.writeFileString(file, code))
			},
			{ discard: true }
		)
	})
