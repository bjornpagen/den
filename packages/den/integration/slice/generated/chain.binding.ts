import { mintDeployment, mintEnvironment } from "@bjornpagen/den/lower/keys"
import {
	any,
	committedFacts,
	dueOf,
	fresh,
	held,
	one,
	only,
	readingOf,
	recordText,
	refusedOf,
	rowsOf,
	signals,
	spawnedOf,
	type SpawnRows
} from "@bjornpagen/den/runtime/bind"
import {
	edgeStep,
	atOnce,
	finishStep,
	rootScope,
	codecTextsOf,
	inputDigest,
	inputFingerprint,
	rowDigest,
	startedStep
} from "@bjornpagen/den/runtime/identity"
import type {
	FlowNeeds,
	Admission,
	Ledger,
	RootRunner,
	ScopeView,
	Snapshot,
	Spawned
} from "@bjornpagen/den/runtime/ledger"
import { UnknownPauseTarget } from "@bjornpagen/den/runtime/ledger"
import { type PauseChains, pauseIn, resumeIn } from "@bjornpagen/den/runtime/seats"
import { settled } from "@bjornpagen/den/runtime/settled"
import { runnerOf } from "@bjornpagen/den/runtime/turn"
/** The ledger port of the flow Chain over its served programs; `den generate` writes it, and nothing edits it. */
import * as g from "@bjornpagen/grizzle"
import * as gCompile from "@bjornpagen/grizzle/compile"
import type * as gRuntime from "@bjornpagen/grizzle/runtime"
import { Array as Arr, Brand, Effect, Option, pipe, Result, Stream } from "effect"
import type { App } from "#integration/slice/app.ts"
import { chain } from "#integration/slice/flows.ts"
import {
	chainRostered,
	seqMint,
	ChainPausable,
	ChainPageReadWeightsRecords,
	ChainPageReadEarlierRecords,
	ChainPageReadTreeRecords,
	chainGraph,
	ChainChainRunInput,
	ChainOrderedInput
} from "#integration/slice/generated/chain.fragment.ts"
import type {
	ChainScope,
	ChainAdmitted,
	ChainFinish,
	ChainStartStep,
	ChainPageInput,
	ChainPageInputFromStart,
	ChainPageInputFromAfter,
	ChainNext,
	ChainKind,
	ChainRootKind
} from "#integration/slice/generated/chain.fragment.ts"
import type {
	chainDenPrograms,
	chainCoordinatorPrograms,
	chainRetirerPrograms,
	chainCommitPrograms
} from "#integration/slice/generated/chain.programs.ts"

/** The names the app's schema declares for its laws, which every name the port reads a refusal by is one of. */
type Laws = g.LawNameOf<typeof App>

/** The text of a row step Page's read `weights` found, its digest's input. */
const ChainPageReadWeightsText = recordText(chain.kinds[0].reads.named.weights)
/** The text of a row step Page's read `earlier` found, its digest's input. */
const ChainPageReadEarlierText = recordText(chain.kinds[0].reads.named.earlier)
/** The text of a row step Page's read `tree` found, its digest's input. */
const ChainPageReadTreeText = recordText(chain.kinds[0].reads.named.tree)
/** The codec text of each declared field of ChainChainRunInput, a request's input row, bound once (grizzle's codecText). */
const chainChainRunInputTexts = Object.freeze({
	feed: gCompile.codecText(ChainChainRunInput.fields.feed),
	pages: gCompile.codecText(ChainChainRunInput.fields.pages)
})
/** The codec text of each declared field of ChainOrderedInput, a request's input row, bound once (grizzle's codecText). */
const chainOrderedInputTexts = Object.freeze({
	feed: gCompile.codecText(ChainOrderedInput.fields.feed),
	pages: gCompile.codecText(ChainOrderedInput.fields.pages)
})
/** The fingerprint of root kind ChainRun's input heading, taken once. */
const chainChainRunHeading = inputFingerprint(
	'99:18:ChainChainRunInput57:4:feed48:8:closedId22:ChainChainRunInputFeed4:news5:sport15:5:pages6:g.int8236:6:digest224:[...pipe([{ scope: scope, root: scope, feed: input.feed, pages: input.pages }], Arr.flatMap((row) => [Result.succeed("ChainChainRunInput"), chainChainRunInputTexts.feed(row.feed), chainChainRunInputTexts.pages(row.pages)]))]'
)
/** The fingerprint of root kind Ordered's input heading, taken once. */
const chainOrderedHeading = inputFingerprint(
	'97:17:ChainOrderedInput56:4:feed47:8:closedId21:ChainOrderedInputFeed4:news5:sport15:5:pages6:g.int8233:6:digest221:[...pipe([{ scope: scope, root: scope, feed: input.feed, pages: input.pages }], Arr.flatMap((row) => [Result.succeed("ChainOrderedInput"), chainOrderedInputTexts.feed(row.feed), chainOrderedInputTexts.pages(row.pages)]))]'
)

/** The handles the ledger calls: den's role's, its coordinator role's, and the app role's commits, from whichever logins serve them. */
export interface ChainHandles {
	readonly den: {
		readonly [K in keyof typeof chainDenPrograms]: gRuntime.MemberHandle<
			(typeof chainDenPrograms)[K]
		>
	}
	readonly coordinator: {
		readonly [K in keyof typeof chainCoordinatorPrograms]: gRuntime.MemberHandle<
			(typeof chainCoordinatorPrograms)[K]
		>
	}
	readonly retirer: {
		readonly [K in keyof typeof chainRetirerPrograms]: gRuntime.MemberHandle<
			(typeof chainRetirerPrograms)[K]
		>
	}
	readonly commits: {
		readonly [K in keyof typeof chainCommitPrograms]: gRuntime.MemberHandle<
			(typeof chainCommitPrograms)[K]
		>
	}
}

interface Rows {
	readonly ChainScope: ReadonlyArray<g.Addition<typeof ChainScope>>
	readonly ChainAdmitted: ReadonlyArray<g.Addition<typeof ChainAdmitted>>
	readonly ChainFinish: ReadonlyArray<g.Addition<typeof ChainFinish>>
	readonly ChainStartStep: ReadonlyArray<g.Addition<typeof ChainStartStep>>
	readonly ChainPageInput: ReadonlyArray<g.Addition<typeof ChainPageInput>>
	readonly ChainPageInputFromStart: ReadonlyArray<g.Addition<typeof ChainPageInputFromStart>>
	readonly ChainPageInputFromAfter: ReadonlyArray<g.Addition<typeof ChainPageInputFromAfter>>
	readonly ChainNext: ReadonlyArray<g.Addition<typeof ChainNext>>
}

/** What a call grows: the rows it inserts, the steps it spawns by when each is due, which the database writes, and what it spawned. */
interface Grown extends SpawnRows<(typeof ChainKind)["handles"][number]> {
	readonly rows: Rows
	readonly spawned: Spawned
}

const pausableOf = (
	target: string
): Effect.Effect<(typeof ChainPausable)["handles"][number], UnknownPauseTarget> =>
	Arr.findFirst(ChainPausable.handles, (handle) => handle === target).pipe(
		Effect.fromOption,
		Effect.mapError(() => new UnknownPauseTarget({ flow: chainRostered, target }))
	)

/** Each app root's request as a host names it, by the root: the flow, the root's scope, and the parameters of its printed request (`chainRequests`), which the app's write commits beside its own and rings once committed, with no ledger opened. */
export const chainAppRequests = Object.freeze({
	Ordered: (key: string, input: Parameters<(typeof chain.kinds)[2]["start"]>[0]) =>
		pipe(rootScope("Chain", "Ordered", key), (scope) => ({
			flow: chainRostered,
			scope,
			params: {
				chainOrderedScope: scope,
				chainOrderedKey: key,
				chainOrderedChainScope: [{ scope, root: scope }],
				chainOrderedChainOrderedInput: [
					{ scope: scope, root: scope, feed: input.feed, pages: input.pages }
				],
				chainOrderedChainRequestedWith: codecTextsOf([
					...pipe(
						[{ scope: scope, root: scope, feed: input.feed, pages: input.pages }],
						Arr.flatMap((row) => [
							Result.succeed("ChainOrderedInput"),
							chainOrderedInputTexts.feed(row.feed),
							chainOrderedInputTexts.pages(row.pages)
						])
					)
				]).pipe(
					Option.map((texts) => ({
						root: scope,
						fingerprint: chainOrderedHeading,
						input: inputDigest("Chain", "Ordered", texts)
					})),
					Option.toArray
				)
			}
		}))
})

/** The ledger of the flow Chain over its handles, with the requests of the roots den requests. */
export const chainLedger = (h: ChainHandles) => {
	const noRows: Rows = {
		ChainScope: [],
		ChainAdmitted: [],
		ChainFinish: [],
		ChainStartStep: [],
		ChainPageInput: [],
		ChainPageInputFromStart: [],
		ChainPageInputFromAfter: [],
		ChainNext: []
	}
	const nothingGrown: Grown = {
		rows: noRows,
		steps: [],
		timed: [],
		spawned: { steps: [], finishes: [] }
	}
	const hasChildren = (grown: Grown, scope: g.Sha256): boolean =>
		Arr.some(grown.rows.ChainStartStep, (s) => g.Sha256.equals(s.scope, scope))
	const joined = (a: Grown, b: Grown): Grown => ({
		rows: {
			ChainScope: [...a.rows.ChainScope, ...b.rows.ChainScope],
			ChainAdmitted: [...a.rows.ChainAdmitted, ...b.rows.ChainAdmitted],
			ChainFinish: [...a.rows.ChainFinish, ...b.rows.ChainFinish],
			ChainStartStep: [...a.rows.ChainStartStep, ...b.rows.ChainStartStep],
			ChainPageInput: [...a.rows.ChainPageInput, ...b.rows.ChainPageInput],
			ChainPageInputFromStart: [
				...a.rows.ChainPageInputFromStart,
				...b.rows.ChainPageInputFromStart
			],
			ChainPageInputFromAfter: [
				...a.rows.ChainPageInputFromAfter,
				...b.rows.ChainPageInputFromAfter
			],
			ChainNext: [...a.rows.ChainNext, ...b.rows.ChainNext]
		},
		steps: [...a.steps, ...b.steps],
		timed: [...a.timed, ...b.timed],
		spawned: {
			steps: [...a.spawned.steps, ...b.spawned.steps],
			finishes: [...a.spawned.finishes, ...b.spawned.finishes]
		}
	})
	const startChainRun = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof chain.kinds)[1]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(chain.kinds[1].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						ChainStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						ChainPageInput: [
							{
								step: key,
								root: root,
								feed: spawn.input.feed,
								seq: seqMint(spawn.input.seq),
								pages: spawn.input.pages,
								from: spawn.input.from._tag
							}
						],
						ChainPageInputFromStart: Arr.flatMap([spawn.input.from], (variant) =>
							variant._tag === "Start" ? [{ step: key, root: root }] : []
						),
						ChainPageInputFromAfter: Arr.flatMap([spawn.input.from], (variant) =>
							variant._tag === "After" ? [{ step: key, root: root, cursor: variant.cursor }] : []
						)
					},
					...spawnedOf(
						{ step: key, kind: "Page", scope: scope },
						dueOf(chain.kinds[0].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const startOrdered = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof chain.kinds)[2]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(chain.kinds[2].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						ChainStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						ChainPageInput: [
							{
								step: key,
								root: root,
								feed: spawn.input.feed,
								seq: seqMint(spawn.input.seq),
								pages: spawn.input.pages,
								from: spawn.input.from._tag
							}
						],
						ChainPageInputFromStart: Arr.flatMap([spawn.input.from], (variant) =>
							variant._tag === "Start" ? [{ step: key, root: root }] : []
						),
						ChainPageInputFromAfter: Arr.flatMap([spawn.input.from], (variant) =>
							variant._tag === "After" ? [{ step: key, root: root, cursor: variant.cursor }] : []
						)
					},
					...spawnedOf(
						{ step: key, kind: "Page", scope: scope },
						dueOf(chain.kinds[0].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const readChainPageInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.chainReadChainPageInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			const variant0_0 = yield* h.den.chainReadChainPageInputFromStart
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			const variant0_1 = yield* h.den.chainReadChainPageInputFromAfter
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.flatMap(row, (found) =>
				Option.all({
					from:
						found.from === "Start"
							? Option.map(variant0_0, () => ({ _tag: "Start" as const }))
							: Option.map(variant0_1, (part) => ({ _tag: "After" as const, cursor: part.cursor }))
				}).pipe(
					Option.map((unions) => ({
						feed: found.feed,
						seq: Brand.nominal<bigint & Brand.Brand<"Seq">>()(found.seq),
						pages: found.pages,
						from: unions.from
					}))
				)
			)
		})
	const readChainChainRunInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.chainReadChainChainRunInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ feed: found.feed, pages: found.pages }))
		})
	const readChainOrderedInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.chainReadChainOrderedInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ feed: found.feed, pages: found.pages }))
		})
	const pauseChains: PauseChains<(typeof ChainPausable)["handles"][number]> = {
		taken: refusedOf<Laws>(["ChainPaused"]),
		turns: h.coordinator.chainPauseTurns.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		live: h.coordinator.chainPausedAll.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		pause: (row) =>
			h.coordinator.chainPause
				.once({ params: {}, facts: { insert: { ChainPaused: [row] } } })
				.pipe(settled, Effect.asVoid),
		resume: (row) =>
			h.coordinator.chainResume
				.once({ params: {}, facts: { insert: { ChainResumed: [row] } } })
				.pipe(settled, Effect.asVoid)
	}
	const coordination: Ledger<never, typeof chainRostered>["coordination"] = {
		seatTurn: () => Effect.succeedNone,
		released: () => Effect.succeed(false),
		exclusives: Effect.succeed([]),
		paused: pauseChains.live,
		holdExclusive: () => Effect.void,
		exclusiveTaken: () => false,
		releaseExclusive: () => Effect.void,
		pause: (target) => Effect.flatMap(pausableOf(target), pauseIn(pauseChains)),
		resume: (target) => Effect.flatMap(pausableOf(target), resumeIn(pauseChains))
	}
	const request = {
		ChainRun: (key: string, input: Parameters<(typeof chain.kinds)[1]["start"]>[0]) =>
			pipe(rootScope("Chain", "ChainRun", key), (scope) =>
				pipe(
					h.den.chainRequestChainRun.once({
						params: {
							chainChainRunScope: scope,
							chainChainRunKey: key,
							chainChainRunChainScope: [{ scope, root: scope }],
							chainChainRunChainChainRunInput: [
								{ scope: scope, root: scope, feed: input.feed, pages: input.pages }
							],
							chainChainRunChainRequestedWith: codecTextsOf([
								...pipe(
									[{ scope: scope, root: scope, feed: input.feed, pages: input.pages }],
									Arr.flatMap((row) => [
										Result.succeed("ChainChainRunInput"),
										chainChainRunInputTexts.feed(row.feed),
										chainChainRunInputTexts.pages(row.pages)
									])
								)
							]).pipe(
								Option.map((texts) => ({
									root: scope,
									fingerprint: chainChainRunHeading,
									input: inputDigest("Chain", "ChainRun", texts)
								})),
								Option.toArray
							)
						},
						facts: {}
					}),
					settled,
					fresh,
					Effect.map((accepted) => ({ flow: chainRostered, scope, fresh: accepted }))
				)
			)
	}
	const runners = {
		Page: runnerOf(
			chain.kinds[0],
			{
				input: ({ root, step }) => readChainPageInput(root, step),
				read: (input) =>
					h.commits.chainReadPage
						.once({ params: chain.kinds[0].reads.params(input), facts: {} })
						.pipe(settled, Effect.flatMap(only)),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = Arr.reduce(
							[
								Arr.reduce(
									Arr.map(chain.edges[0].next(done.input, done.output), (input, ordinal): Grown =>
										pipe(edgeStep(done.turn.step, "Next", ordinal), (key): Grown => ({
											rows: {
												...noRows,
												ChainNext: [
													{
														from: done.turn.step,
														ordinal: BigInt(ordinal),
														to: key,
														root: done.turn.root
													}
												],
												ChainPageInput: [
													{
														step: key,
														root: done.turn.root,
														feed: input.feed,
														seq: seqMint(input.seq),
														pages: input.pages,
														from: input.from._tag
													}
												],
												ChainPageInputFromStart: Arr.flatMap([input.from], (variant) =>
													variant._tag === "Start" ? [{ step: key, root: done.turn.root }] : []
												),
												ChainPageInputFromAfter: Arr.flatMap([input.from], (variant) =>
													variant._tag === "After"
														? [{ step: key, root: done.turn.root, cursor: variant.cursor }]
														: []
												)
											},
											...spawnedOf(
												{ step: key, kind: "Page", scope: done.turn.scope },
												dueOf(chain.kinds[0].due, input)
											)
										}))
									),
									nothingGrown,
									joined
								)
							],
							nothingGrown,
							joined
						)
						const recordedWeights = yield* Effect.forEach(done.rows.weights, (row) =>
							Effect.map(ChainPageReadWeightsText(row), (text) => ({
								row,
								digest: rowDigest("weights", text)
							}))
						)
						const uniqueWeights = Arr.dedupeWith(recordedWeights, (a, b) =>
							g.Sha256.equals(a.digest, b.digest)
						)
						const recordedEarlier = yield* Effect.forEach(done.rows.earlier, (row) =>
							Effect.map(ChainPageReadEarlierText(row), (text) => ({
								row,
								digest: rowDigest("earlier", text)
							}))
						)
						const uniqueEarlier = Arr.dedupeWith(recordedEarlier, (a, b) =>
							g.Sha256.equals(a.digest, b.digest)
						)
						const recordedTree = yield* Effect.forEach(done.rows.tree, (row) =>
							Effect.map(ChainPageReadTreeText(row), (text) => ({
								row,
								digest: rowDigest("tree", text)
							}))
						)
						const uniqueTree = Arr.dedupeWith(recordedTree, (a, b) =>
							g.Sha256.equals(a.digest, b.digest)
						)
						const outcome = yield* settled(
							h.commits.chainCommitPage.once({
								params: { steps: grown.steps, root: done.turn.root, ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											...grown.rows,
											ChainResult: [
												{ step: done.turn.step, root: done.turn.root, outcome: "done" }
											],
											ChainDone: [{ step: done.turn.step, root: done.turn.root }],
											ChainHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											ChainPageOutput: [
												{
													step: done.turn.step,
													root: done.turn.root,
													seq: seqMint(done.output.seq),
													items: done.output.items,
													earlier: done.output.earlier,
													next: done.output.next._tag
												}
											],
											ChainPageOutputNextLast: Arr.flatMap([done.output.next], (variant) =>
												variant._tag === "Last"
													? [{ step: done.turn.step, root: done.turn.root }]
													: []
											),
											ChainPageOutputNextNext: Arr.flatMap([done.output.next], (variant) =>
												variant._tag === "Next"
													? [{ step: done.turn.step, root: done.turn.root, cursor: variant.cursor }]
													: []
											),
											...g.recordsFacts(
												chainGraph,
												ChainPageReadWeightsRecords
											)(
												Arr.map(
													uniqueWeights,
													(found) => [{ digest: found.digest }, found.row] as const
												)
											),
											ChainPageReadWeights: Arr.map(recordedWeights, (found, ordinal) => ({
												step: done.turn.step,
												root: done.turn.root,
												ordinal: BigInt(ordinal),
												digest: found.digest
											})),
											...g.recordsFacts(
												chainGraph,
												ChainPageReadEarlierRecords
											)(
												Arr.map(
													uniqueEarlier,
													(found) => [{ digest: found.digest }, found.row] as const
												)
											),
											ChainPageReadEarlier: Arr.map(recordedEarlier, (found, ordinal) => ({
												step: done.turn.step,
												root: done.turn.root,
												ordinal: BigInt(ordinal),
												digest: found.digest
											})),
											...g.recordsFacts(
												chainGraph,
												ChainPageReadTreeRecords
											)(
												Arr.map(
													uniqueTree,
													(found) => [{ digest: found.digest }, found.row] as const
												)
											),
											ChainPageReadTree: Arr.map(recordedTree, (found, ordinal) => ({
												step: done.turn.step,
												root: done.turn.root,
												ordinal: BigInt(ordinal),
												digest: found.digest
											}))
										}
									},
									done.writes.facts
								)
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.none()
		),
		ChainRunFinish: runnerOf(
			{
				name: "ChainRunFinish",
				uses: chain.kinds[1].finish.uses,
				retry: chain.kinds[1].finish.retry,
				waits: chain.kinds[1].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof chain.kinds)[1]["start"]>[0]
					readonly endings: Parameters<(typeof chain.kinds)[1]["finish"]["body"]>[1]
				}) => chain.kinds[1].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.chainStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readChainChainRunInput(root, scope)
						if (Option.isNone(input)) {
							return Option.none()
						}
						const outputPageRows = yield* h.den.chainOutputsChainRunPage
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const outputPageVariant0_0 = yield* h.den.chainOutputsChainRunPageNextLast
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const outputPageVariant0_1 = yield* h.den.chainOutputsChainRunPageNextNext
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputPageRows = yield* h.den.chainInputsChainRunPage
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputPageVariant0_0 = yield* h.den.chainInputsChainRunPageFromStart
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputPageVariant0_1 = yield* h.den.chainInputsChainRunPageFromAfter
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const failuresPage = yield* h.den.chainFailuresChainRunPage
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputPage = (child: (typeof inputPageRows)[number]["step"]) =>
							Arr.findFirst(inputPageRows, (row) => g.Sha256.equals(row.step, child)).pipe(
								Option.flatMap((row) =>
									Option.all({
										from:
											row.from === "Start"
												? Option.map(
														Arr.findFirst(inputPageVariant0_0, (o) =>
															g.Sha256.equals(o.step, row.step)
														),
														() => ({ _tag: "Start" as const })
													)
												: Option.map(
														Arr.findFirst(inputPageVariant0_1, (o) =>
															g.Sha256.equals(o.step, row.step)
														),
														(part) => ({ _tag: "After" as const, cursor: part.cursor })
													)
									}).pipe(
										Option.map((unions) => ({
											feed: row.feed,
											seq: Brand.nominal<bigint & Brand.Brand<"Seq">>()(row.seq),
											pages: row.pages,
											from: unions.from
										}))
									)
								),
								held
							)
						const Page = [
							...(yield* Effect.forEach(outputPageRows, (row) =>
								Effect.map(
									Effect.all({
										input: inputPage(row.step),
										output: Option.all({
											next:
												row.next === "Last"
													? Option.map(
															Arr.findFirst(outputPageVariant0_0, (o) =>
																g.Sha256.equals(o.step, row.step)
															),
															() => ({ _tag: "Last" as const })
														)
													: Option.map(
															Arr.findFirst(outputPageVariant0_1, (o) =>
																g.Sha256.equals(o.step, row.step)
															),
															(part) => ({ _tag: "Next" as const, cursor: part.cursor })
														)
										}).pipe(
											Option.map((unions) => ({
												seq: Brand.nominal<bigint & Brand.Brand<"Seq">>()(row.seq),
												items: row.items,
												earlier: row.earlier,
												next: unions.next
											})),
											held
										)
									}),
									(ended) => ({ _tag: "Done" as const, ...ended })
								)
							)),
							...(yield* Effect.forEach(failuresPage, (failed) =>
								Effect.map(inputPage(failed.step), (given) => ({
									_tag: "Failed" as const,
									input: given
								}))
							))
						]
						return Option.some({ input: input.value, endings: { Page } })
					}),
				read: () => Effect.succeed([]),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.chainCommitChainRunFinish.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											ChainResult: [
												{ step: done.turn.step, root: done.turn.root, outcome: "done" }
											],
											ChainDone: [{ step: done.turn.step, root: done.turn.root }],
											ChainHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											ChainChainRunFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
										}
									},
									done.writes.facts
								)
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("ChainRun")
		),
		OrderedFinish: runnerOf(
			{
				name: "OrderedFinish",
				uses: chain.kinds[2].finish.uses,
				retry: chain.kinds[2].finish.retry,
				waits: chain.kinds[2].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof chain.kinds)[2]["start"]>[0]
					readonly endings: Parameters<(typeof chain.kinds)[2]["finish"]["body"]>[1]
				}) => chain.kinds[2].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.chainStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readChainOrderedInput(root, scope)
						if (Option.isNone(input)) {
							return Option.none()
						}
						const outputPageRows = yield* h.den.chainOutputsOrderedPage
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const outputPageVariant0_0 = yield* h.den.chainOutputsOrderedPageNextLast
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const outputPageVariant0_1 = yield* h.den.chainOutputsOrderedPageNextNext
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputPageRows = yield* h.den.chainInputsOrderedPage
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputPageVariant0_0 = yield* h.den.chainInputsOrderedPageFromStart
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputPageVariant0_1 = yield* h.den.chainInputsOrderedPageFromAfter
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const failuresPage = yield* h.den.chainFailuresOrderedPage
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputPage = (child: (typeof inputPageRows)[number]["step"]) =>
							Arr.findFirst(inputPageRows, (row) => g.Sha256.equals(row.step, child)).pipe(
								Option.flatMap((row) =>
									Option.all({
										from:
											row.from === "Start"
												? Option.map(
														Arr.findFirst(inputPageVariant0_0, (o) =>
															g.Sha256.equals(o.step, row.step)
														),
														() => ({ _tag: "Start" as const })
													)
												: Option.map(
														Arr.findFirst(inputPageVariant0_1, (o) =>
															g.Sha256.equals(o.step, row.step)
														),
														(part) => ({ _tag: "After" as const, cursor: part.cursor })
													)
									}).pipe(
										Option.map((unions) => ({
											feed: row.feed,
											seq: Brand.nominal<bigint & Brand.Brand<"Seq">>()(row.seq),
											pages: row.pages,
											from: unions.from
										}))
									)
								),
								held
							)
						const Page = [
							...(yield* Effect.forEach(outputPageRows, (row) =>
								Effect.map(
									Effect.all({
										input: inputPage(row.step),
										output: Option.all({
											next:
												row.next === "Last"
													? Option.map(
															Arr.findFirst(outputPageVariant0_0, (o) =>
																g.Sha256.equals(o.step, row.step)
															),
															() => ({ _tag: "Last" as const })
														)
													: Option.map(
															Arr.findFirst(outputPageVariant0_1, (o) =>
																g.Sha256.equals(o.step, row.step)
															),
															(part) => ({ _tag: "Next" as const, cursor: part.cursor })
														)
										}).pipe(
											Option.map((unions) => ({
												seq: Brand.nominal<bigint & Brand.Brand<"Seq">>()(row.seq),
												items: row.items,
												earlier: row.earlier,
												next: unions.next
											})),
											held
										)
									}),
									(ended) => ({ _tag: "Done" as const, ...ended })
								)
							)),
							...(yield* Effect.forEach(failuresPage, (failed) =>
								Effect.map(inputPage(failed.step), (given) => ({
									_tag: "Failed" as const,
									input: given
								}))
							))
						]
						return Option.some({ input: input.value, endings: { Page } })
					}),
				read: () => Effect.succeed([]),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.chainCommitOrderedFinish.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											ChainResult: [
												{ step: done.turn.step, root: done.turn.root, outcome: "done" }
											],
											ChainDone: [{ step: done.turn.step, root: done.turn.root }],
											ChainHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											ChainOrderedFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
										}
									},
									done.writes.facts
								)
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("Ordered")
		)
	}
	const roots: { readonly [K in (typeof ChainRootKind)["handles"][number]]: RootRunner } = {
		ChainRun: {
			window: chain.kinds[1].window,
			precondition: chain.kinds[1].precondition,
			exclusive: chain.kinds[1].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readChainChainRunInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startChainRun(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "ChainRunFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof ChainAdmitted>> = [
						...grown.rows.ChainAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof ChainFinish>> = [
						...grown.rows.ChainFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.chainAdmit.once({
							params: { steps, root: scope },
							facts: {
								insert: {
									ChainScope: grown.rows.ChainScope,
									ChainStartStep: grown.rows.ChainStartStep,
									ChainPageInput: grown.rows.ChainPageInput,
									ChainPageInputFromStart: grown.rows.ChainPageInputFromStart,
									ChainPageInputFromAfter: grown.rows.ChainPageInputFromAfter,
									ChainAdmitted: admitted,
									ChainFinish: finishes
								}
							}
						})
					)
					return Option.some({
						outcome,
						spawned: {
							steps: grown.spawned.steps,
							finishes: [...grown.spawned.finishes, ...(hasChildren(grown, scope) ? [] : [finish])]
						}
					})
				})
		},
		Ordered: {
			window: chain.kinds[2].window,
			precondition: chain.kinds[2].precondition,
			exclusive: chain.kinds[2].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readChainOrderedInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startOrdered(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "OrderedFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof ChainAdmitted>> = [
						...grown.rows.ChainAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof ChainFinish>> = [
						...grown.rows.ChainFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.chainAdmit.once({
							params: { steps, root: scope },
							facts: {
								insert: {
									ChainScope: grown.rows.ChainScope,
									ChainStartStep: grown.rows.ChainStartStep,
									ChainPageInput: grown.rows.ChainPageInput,
									ChainPageInputFromStart: grown.rows.ChainPageInputFromStart,
									ChainPageInputFromAfter: grown.rows.ChainPageInputFromAfter,
									ChainAdmitted: admitted,
									ChainFinish: finishes
								}
							}
						})
					)
					return Option.some({
						outcome,
						spawned: {
							steps: grown.spawned.steps,
							finishes: [...grown.spawned.finishes, ...(hasChildren(grown, scope) ? [] : [finish])]
						}
					})
				})
		}
	}
	const ledger: Ledger<FlowNeeds<typeof chain>, typeof chainRostered> = {
		flow: chainRostered,
		lost: refusedOf<Laws>([
			"ChainResult",
			"ChainHeld",
			"ChainRetry",
			"ChainFenced",
			"ChainAdmitted",
			"ChainStep",
			"ChainClaimOfStep",
			"ChainClaimAfterEnd"
		]),
		seatTaken: () => false,
		now: h.den.chainNow.once({ params: {}, facts: {} }).pipe(settled, Effect.flatMap(readingOf)),
		reading: (environment) =>
			h.den.chainReading
				.once({ params: { "serving.environment": mintEnvironment(environment) }, facts: {} })
				.pipe(
					settled,
					Effect.flatMap((rows) =>
						Effect.flatMap(only(rows), (row) =>
							Effect.map(readingOf(row.now), (now) => ({ now, serving: Arr.head(row.serving) }))
						)
					)
				),
		promote: (host, over) =>
			over.pipe(
				Option.match({
					onNone: () =>
						settled(
							h.coordinator.chainPromoteFirst.once({
								params: {
									environment: mintEnvironment(host.environment),
									deployment: mintDeployment(host.deployment)
								},
								facts: {}
							})
						),
					onSome: (after) =>
						settled(
							h.coordinator.chainPromoteAfter.once({
								params: {
									environment: mintEnvironment(host.environment),
									deployment: mintDeployment(host.deployment),
									after
								},
								facts: {}
							})
						)
				}),
				Effect.asVoid
			),
		authenticated: h.commits.chainAuthenticated
			.once({ params: {}, facts: {} })
			.pipe(settled, Effect.asVoid),
		holds: Effect.succeed([]),
		stepOf: (at) =>
			h.den.chainStepOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) =>
					Option.map(one(rows), (row) => ({
						runner: runners[row.kind],
						scope: row.scope,
						due: row.due
					}))
				)
			),
		resultOf: (at) =>
			h.den.chainResultOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.outcome))
			),
		heldOf: (at) =>
			h.den.chainHeldOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.attempt))
			),
		claimsOf: (at) =>
			h.den.chainClaimsOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		retriesOf: (at) =>
			h.den.chainRetriesOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		fencedOf: (at) =>
			h.den.chainFencedOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		scopeOf: ({ root, scope }) =>
			Effect.gen(function* () {
				if (!g.Sha256.equals(root, scope)) {
					return Option.none()
				}
				const standing = yield* h.den.chainRootOf
					.once({ params: { root }, facts: {} })
					.pipe(settled, Effect.map(one))
				if (Option.isNone(standing)) {
					return Option.none()
				}
				const admitted = yield* h.den.chainAdmittedOf
					.once({ params: { root, scope }, facts: {} })
					.pipe(settled, Effect.map(one))
				const skipped = yield* h.den.chainSkippedOf
					.once({ params: { root, scope }, facts: {} })
					.pipe(settled, Effect.map(one))
				const admission: Admission = Option.isSome(admitted)
					? "admitted"
					: Option.isSome(skipped)
						? "skipped"
						: "requested"
				return Option.some<ScopeView>({
					place: "root",
					scope,
					kind: standing.value.kind,
					key: standing.value.key,
					at: standing.value.at,
					admission,
					exclusive: Option.none(),
					runner: roots[standing.value.kind]
				})
			}),
		unended: ({ root, scope }) =>
			h.den.chainUnendedSteps.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		finished: ({ root, scope }) =>
			h.den.chainFinished.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		busy: Effect.succeed([]),
		awaits: [],
		awaiting: () => Effect.succeed(false),
		ready: Effect.succeed([]),
		claim: (row) =>
			h.den.chainClaim
				.once({
					params: { budget: row.budget },
					facts: {
						insert: { ChainClaim: [{ step: row.step, root: row.root }], ChainEnded: row.lapsed }
					}
				})
				.pipe(
					settled,
					Effect.flatMap((outcome) =>
						Effect.map(only(rowsOf(outcome.reads.held)), (c) => c.attempt)
					)
				),
		retry: (row) =>
			settled(
				h.den.chainRetry.once({
					params: {
						step: row.step,
						attempt: row.attempt,
						delay: row.delay,
						why: row.why,
						root: row.root
					},
					facts: {
						insert: { ChainEnded: [{ step: row.step, root: row.root, attempt: row.attempt }] }
					}
				})
			),
		fence: (row) =>
			settled(
				h.den.chainFence.once({
					params: {},
					facts: {
						insert: {
							ChainEnded: [{ step: row.step, root: row.root, attempt: row.attempt }],
							ChainFenced: [row]
						}
					}
				})
			),
		refuse: ({ step, root, attempt }, law) =>
			settled(
				h.den.chainRefuse.once({
					params: {},
					facts: {
						insert: {
							ChainResult: [{ step, root, outcome: "failed" }],
							ChainFailed: [{ step, root }],
							ChainHeld: [{ step, root, attempt }],
							ChainRefusal: [{ step, root, law }]
						}
					}
				})
			),
		skip: (scope, by) =>
			settled(
				h.den.chainSkip.once({
					params: {},
					facts: { insert: { ChainSkipped: [{ scope, by, root: scope }] } }
				})
			),
		exhaust: ({ step, root, attempt }) =>
			settled(
				h.den.chainExhaust.once({
					params: {},
					facts: {
						insert: {
							ChainResult: [{ step, root, outcome: "failed" }],
							ChainFailed: [{ step, root }],
							ChainHeld: [{ step, root, attempt }],
							ChainExhausted: [{ step, root }]
						}
					}
				})
			),
		queueHead: () => Effect.succeedNone,
		finishedRoots: h.den.chainFinishedRoots.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => row.scope))
		),
		retire: (root) => settled(h.retirer.chainRetire.once({ params: { root }, facts: {} })),
		snapshot: h.den.chainSnapshot.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.flatMap((rows) =>
				Effect.map(only(rows), (read): Snapshot<FlowNeeds<typeof chain>> => {
					const view = (scope: g.Sha256, admission: Admission): ReadonlyArray<ScopeView> =>
						Option.match(
							Arr.findFirst(read.roots, (o) => g.Sha256.equals(o.scope, scope)),
							{
								onSome: (o): ReadonlyArray<ScopeView> => [
									{
										place: "root",
										scope,
										kind: o.kind,
										key: o.key,
										at: o.at,
										admission,
										exclusive: Option.none(),
										runner: roots[o.kind]
									}
								],
								onNone: (): ReadonlyArray<ScopeView> => []
							}
						)
					return {
						steps: Arr.map(read.steps, (s) => ({
							step: s.step,
							root: s.root,
							runner: runners[s.kind],
							scope: s.scope,
							due: s.due
						})),
						claims: read.claims,
						retries: read.retries,
						fenced: read.fenced,
						scopes: [
							...Arr.flatMap(read.requested, (s) => view(s.scope, "requested")),
							...Arr.flatMap(read.running, (s) => view(s.scope, "admitted"))
						],
						holds: [],
						exclusives: [],
						paused: Arr.map(read.paused, (row) => row.target),
						busy: [],
						awaiting: []
					}
				})
			)
		),
		changes: Stream.mergeAll(
			[
				signals(h.den.chainPending.watch({ params: {}, facts: {} })),
				signals(h.den.chainRequested.watch({ params: {}, facts: {} })),
				signals(h.den.chainRunning.watch({ params: {}, facts: {} })),
				signals(h.coordinator.chainPausedAll.watch({ params: {}, facts: {} }))
			],
			{ concurrency: "unbounded" }
		),
		coordination,
		scheduled: []
	}
	return {
		ledger,
		request
	}
}
