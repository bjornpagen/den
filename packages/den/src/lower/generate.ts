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
	printRoster,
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
			spawner
				.spawn(
					ChildProcess.make("oxfmt", [`--stdin-filepath=${file}`], {
						stdin: Stream.encodeText(Stream.make(source))
					})
				)
				.pipe(
					Effect.flatMap((handle) =>
						Effect.all([handle.stdout.pipe(Stream.decodeText, Stream.mkString), handle.exitCode], {
							concurrency: "unbounded"
						})
					),
					Effect.scoped,
					Effect.mapError((error) => new Unformatted({ file, why: String(error) }))
				)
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

/** A flow of an app as `den generate` writes it: the flow, its placement, and the directory and file names of its modules. */
export interface AppFlow {
	readonly flow: AnyFlow
	readonly place: Placement
	readonly directory: string
	readonly files: { readonly fragment: string; readonly programs: string; readonly binding: string }
}

/**
 * The app's roster: its flows' names in their order, each once. Two flows of one name would lower to the same relations
 * and be one roster entry, so they are refused.
 */
const rosterOf = (flows: Arr.NonEmptyReadonlyArray<AppFlow>): Arr.NonEmptyReadonlyArray<string> => {
	const names = Arr.map(flows, (f) => f.flow.name)
	Arr.forEach(names, (name, index) => {
		if (Arr.contains(Arr.take(names, index), name)) {
			throw new Refused({
				declaration: `flow ${name}`,
				why: "the app's roster names it twice, and two flows of one name lower to the same relations"
			})
		}
	})
	return names
}

/**
 * `den generate`: writes an app's whole set of flows at once, so nothing but this one roster names which flows the app
 * serves. Each flow's three modules go into its directory under the file names its `files` gives, and the app's roster
 * module (printRoster) into the file `roster`, which each flow's placement names as `roster`; each module as the
 * repository's formatter leaves it (formatted), so a run reproduces the committed text byte for byte. Every fragment
 * names its flow in the roster and the app's ledgers take one of every flow the roster names, so a flow whose fragment
 * the app's schema holds and whose ledger the app does not serve fails to compile.
 */
export const generate = (flows: Arr.NonEmptyReadonlyArray<AppFlow>, roster: string) =>
	Effect.gen(function* () {
		const fs = yield* FileSystem.FileSystem
		const path = yield* Path.Path
		const written = (file: string, text: string) =>
			Effect.flatMap(formatted(file, text), (code) => fs.writeFileString(file, code))
		const names = rosterOf(flows)
		yield* Effect.forEach(
			flows,
			({ flow, place, directory, files }) => {
				const modules = printed(flow, place)
				return Effect.forEach(
					[
						[files.fragment, modules.fragment],
						[files.programs, modules.programs],
						[files.binding, modules.binding]
					] as const,
					([name, text]) => written(path.join(directory, name), text),
					{ discard: true }
				)
			},
			{ discard: true }
		)
		yield* written(roster, printRoster(names))
	})
