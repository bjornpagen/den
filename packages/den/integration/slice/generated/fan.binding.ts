import { mintDeployment, mintEnvironment } from "@bjornpagen/den/lower/keys"
import {
	any,
	committedFacts,
	derivedKey,
	dueOf,
	exclusiveRows,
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
	atOnce,
	finishStep,
	rootScope,
	codecTextsOf,
	inputDigest,
	inputFingerprint,
	rowDigest,
	startedScope,
	startedStep
} from "@bjornpagen/den/runtime/identity"
import type {
	FlowNeeds,
	ExclusiveTurn,
	Admission,
	Ledger,
	RootRunner,
	ScopeView,
	SeatAt,
	Snapshot,
	Spawned
} from "@bjornpagen/den/runtime/ledger"
import { UnknownPauseTarget } from "@bjornpagen/den/runtime/ledger"
import { type PauseChains, pauseIn, resumeIn } from "@bjornpagen/den/runtime/seats"
import { settled } from "@bjornpagen/den/runtime/settled"
import { runnerOf } from "@bjornpagen/den/runtime/turn"
/** The ledger port of the flow Fan over its served programs; `den generate` writes it, and nothing edits it. */
import * as g from "@bjornpagen/grizzle"
import * as gCompile from "@bjornpagen/grizzle/compile"
import type * as gRuntime from "@bjornpagen/grizzle/runtime"
import { Array as Arr, Effect, Option, pipe, Result, Stream } from "effect"
import type { App } from "#integration/slice/app.ts"
import { fan } from "#integration/slice/flows.ts"
import {
	fanRostered,
	FanRootKind,
	FanPausable,
	FanResource,
	FanSquareReadWeightsRecords,
	fanGraph,
	FanFanRunInput,
	FanSweepInput
} from "#integration/slice/generated/fan.fragment.ts"
import type {
	FanScope,
	FanWithin,
	FanAdmitted,
	FanFinish,
	FanStartStep,
	FanStartScope,
	FanSquareInput,
	FanDustInput,
	FanMopInput,
	FanBatchInput,
	FanKind
} from "#integration/slice/generated/fan.fragment.ts"
import type {
	fanDenPrograms,
	fanCoordinatorPrograms,
	fanRetirerPrograms,
	fanCommitPrograms
} from "#integration/slice/generated/fan.programs.ts"

/** The names the app's schema declares for its laws, which every name the port reads a refusal by is one of. */
type Laws = g.LawNameOf<typeof App>

/** The text of a row step Square's read `weights` found, its digest's input. */
const FanSquareReadWeightsText = recordText(fan.kinds[0].reads.named.weights)
/** The codec text of each declared field of FanFanRunInput, a request's input row, bound once (grizzle's codecText). */
const fanFanRunInputTexts = Object.freeze({
	batch: gCompile.codecText(FanFanRunInput.fields.batch),
	size: gCompile.codecText(FanFanRunInput.fields.size)
})
/** The codec text of each declared field of FanSweepInput, a request's input row, bound once (grizzle's codecText). */
const fanSweepInputTexts = Object.freeze({ sweep: gCompile.codecText(FanSweepInput.fields.sweep) })
/** The fingerprint of root kind FanRun's input heading, taken once. */
const fanFanRunHeading = inputFingerprint(
	'50:14:FanFanRunInput13:5:batch4:Text14:4:size6:g.int8224:6:digest212:[...pipe([{ scope: scope, root: scope, batch: input.batch, size: input.size }], Arr.flatMap((row) => [Result.succeed("FanFanRunInput"), fanFanRunInputTexts.batch(row.batch), fanFanRunInputTexts.size(row.size)]))]'
)
/** The fingerprint of root kind Sweep's input heading, taken once. */
const fanSweepHeading = inputFingerprint(
	'32:13:FanSweepInput13:5:sweep4:Text168:6:digest156:[...pipe([{ scope: scope, root: scope, sweep: input.sweep }], Arr.flatMap((row) => [Result.succeed("FanSweepInput"), fanSweepInputTexts.sweep(row.sweep)]))]'
)

/** The handles the ledger calls: den's role's, its coordinator role's, and the app role's commits, from whichever logins serve them. */
export interface FanHandles {
	readonly den: {
		readonly [K in keyof typeof fanDenPrograms]: gRuntime.MemberHandle<(typeof fanDenPrograms)[K]>
	}
	readonly coordinator: {
		readonly [K in keyof typeof fanCoordinatorPrograms]: gRuntime.MemberHandle<
			(typeof fanCoordinatorPrograms)[K]
		>
	}
	readonly retirer: {
		readonly [K in keyof typeof fanRetirerPrograms]: gRuntime.MemberHandle<
			(typeof fanRetirerPrograms)[K]
		>
	}
	readonly commits: {
		readonly [K in keyof typeof fanCommitPrograms]: gRuntime.MemberHandle<
			(typeof fanCommitPrograms)[K]
		>
	}
}

interface Rows {
	readonly FanScope: ReadonlyArray<g.Addition<typeof FanScope>>
	readonly FanWithin: ReadonlyArray<g.Addition<typeof FanWithin>>
	readonly FanAdmitted: ReadonlyArray<g.Addition<typeof FanAdmitted>>
	readonly FanFinish: ReadonlyArray<g.Addition<typeof FanFinish>>
	readonly FanStartStep: ReadonlyArray<g.Addition<typeof FanStartStep>>
	readonly FanStartScope: ReadonlyArray<g.Addition<typeof FanStartScope>>
	readonly FanSquareInput: ReadonlyArray<g.Addition<typeof FanSquareInput>>
	readonly FanDustInput: ReadonlyArray<g.Addition<typeof FanDustInput>>
	readonly FanMopInput: ReadonlyArray<g.Addition<typeof FanMopInput>>
	readonly FanBatchInput: ReadonlyArray<g.Addition<typeof FanBatchInput>>
}

/** What a call grows: the rows it inserts, the steps it spawns by when each is due, which the database writes, and what it spawned. */
interface Grown extends SpawnRows<(typeof FanKind)["handles"][number]> {
	readonly rows: Rows
	readonly spawned: Spawned
}

const rootKindOf = (name: string): Option.Option<(typeof FanRootKind)["handles"][number]> =>
	Arr.findFirst(FanRootKind.handles, (handle) => handle === name)
const pausableOf = (
	target: string
): Effect.Effect<(typeof FanPausable)["handles"][number], UnknownPauseTarget> =>
	Arr.findFirst(FanPausable.handles, (handle) => handle === target).pipe(
		Effect.fromOption,
		Effect.mapError(() => new UnknownPauseTarget({ flow: fanRostered, target }))
	)
const resourceOf = (name: string): Option.Option<(typeof FanResource)["handles"][number]> =>
	Arr.findFirst(FanResource.handles, (handle) => handle === name)
const holdsOf = (seats: ReadonlyArray<SeatAt>) =>
	Arr.flatMap(seats, (taken) =>
		resourceOf(taken.resource).pipe(
			Option.map((resource) => ({ resource, seat: taken.seat })),
			Option.toArray
		)
	)
const exclusiveTurnsOf = (turns: ReadonlyArray<ExclusiveTurn>) =>
	Arr.flatMap(turns, (turn) =>
		rootKindOf(turn.kind).pipe(
			Option.map((kind) => ({ kind, key: turn.key, turn: turn.turn })),
			Option.toArray
		)
	)

/** Each app root's request as a host names it, by the root: the flow, the root's scope, and the parameters of its printed request (`fanRequests`), which the app's write commits beside its own and rings once committed, with no ledger opened. */
export const fanAppRequests = Object.freeze({
	Wanted: (
		key: Extract<(typeof fan.kinds)[6]["from"], { readonly kind: "derived" }>["key"]["Type"]
	) =>
		pipe(derivedKey(["batch"], key), (keyText) =>
			pipe(rootScope("Fan", "Wanted", keyText), (scope) =>
				pipe(exclusiveRows("Fan", "Wanted", fan.kinds[6].exclusive, key, scope), (keys) => ({
					flow: fanRostered,
					scope,
					params: {
						fanWantedScope: scope,
						fanWantedKey: keyText,
						fanWantedFanScope: [{ scope, root: scope }],
						fanWantedFanExclusiveKey: Arr.map(keys, (k) => ({ ...k, root: scope })),
						fanWantedKeyBatch: key.batch
					}
				}))
			)
		)
})

/** The ledger of the flow Fan over its handles, with the requests of the roots den requests. */
export const fanLedger = (h: FanHandles) => {
	const noRows: Rows = {
		FanScope: [],
		FanWithin: [],
		FanAdmitted: [],
		FanFinish: [],
		FanStartStep: [],
		FanStartScope: [],
		FanSquareInput: [],
		FanDustInput: [],
		FanMopInput: [],
		FanBatchInput: []
	}
	const nothingGrown: Grown = {
		rows: noRows,
		steps: [],
		timed: [],
		spawned: { steps: [], finishes: [] }
	}
	const hasChildren = (grown: Grown, scope: g.Sha256): boolean =>
		Arr.some(grown.rows.FanStartStep, (s) => g.Sha256.equals(s.scope, scope)) ||
		Arr.some(grown.rows.FanStartScope, (s) => g.Sha256.equals(s.scope, scope))
	const joined = (a: Grown, b: Grown): Grown => ({
		rows: {
			FanScope: [...a.rows.FanScope, ...b.rows.FanScope],
			FanWithin: [...a.rows.FanWithin, ...b.rows.FanWithin],
			FanAdmitted: [...a.rows.FanAdmitted, ...b.rows.FanAdmitted],
			FanFinish: [...a.rows.FanFinish, ...b.rows.FanFinish],
			FanStartStep: [...a.rows.FanStartStep, ...b.rows.FanStartStep],
			FanStartScope: [...a.rows.FanStartScope, ...b.rows.FanStartScope],
			FanSquareInput: [...a.rows.FanSquareInput, ...b.rows.FanSquareInput],
			FanDustInput: [...a.rows.FanDustInput, ...b.rows.FanDustInput],
			FanMopInput: [...a.rows.FanMopInput, ...b.rows.FanMopInput],
			FanBatchInput: [...a.rows.FanBatchInput, ...b.rows.FanBatchInput]
		},
		steps: [...a.steps, ...b.steps],
		timed: [...a.timed, ...b.timed],
		spawned: {
			steps: [...a.spawned.steps, ...b.spawned.steps],
			finishes: [...a.spawned.finishes, ...b.spawned.finishes]
		}
	})
	const startBatch = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof fan.kinds)[1]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(fan.kinds[1].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						FanStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						FanSquareInput: [{ step: key, root: root, batch: spawn.input.batch, n: spawn.input.n }]
					},
					...spawnedOf(
						{ step: key, kind: "Square", scope: scope },
						dueOf(fan.kinds[0].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const startFanRun = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof fan.kinds)[2]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(fan.kinds[2].start(input), (spawn, ordinal): Grown =>
				pipe(startedScope(scope, ordinal), (key): Grown =>
					pipe(startBatch(root, key, spawn.input), (inner): Grown =>
						pipe(finishStep(key), (finish): Grown =>
							joined(inner, {
								rows: {
									...noRows,
									FanScope: [{ scope: key, root: root }],
									FanWithin: [{ scope: key, parent: scope, kind: "Batch", root: root }],
									FanAdmitted: [{ scope: key, root: root }],
									FanFinish: [{ scope: key, step: finish, root: root }],
									FanStartScope: [{ scope, ordinal: BigInt(ordinal), child: key, root }],
									FanBatchInput: [
										{ scope: key, root: root, batch: spawn.input.batch, size: spawn.input.size }
									]
								},
								steps: [{ step: finish, kind: "BatchFinish", scope: key, delay: atOnce }],
								timed: [],
								spawned: { steps: [], finishes: hasChildren(inner, key) ? [] : [finish] }
							})
						)
					)
				)
			),
			nothingGrown,
			joined
		)
	const startSweep = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof fan.kinds)[5]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(fan.kinds[5].start(input), (spawn, ordinal): Grown => {
				switch (spawn.kind) {
					case "Dust":
						return pipe(startedStep(scope, ordinal), (key): Grown => ({
							rows: {
								...noRows,
								FanStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
								FanDustInput: [{ step: key, root: root, sweep: spawn.input.sweep }]
							},
							...spawnedOf(
								{ step: key, kind: "Dust", scope: scope },
								dueOf(fan.kinds[3].due, spawn.input)
							)
						}))
					case "Mop":
						return pipe(startedStep(scope, ordinal), (key): Grown => ({
							rows: {
								...noRows,
								FanStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
								FanMopInput: [{ step: key, root: root, sweep: spawn.input.sweep }]
							},
							...spawnedOf(
								{ step: key, kind: "Mop", scope: scope },
								dueOf(fan.kinds[4].due, spawn.input)
							)
						}))
				}
			}),
			nothingGrown,
			joined
		)
	const startWanted = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof fan.kinds)[6]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(fan.kinds[6].start(input), (spawn, ordinal): Grown =>
				pipe(startedScope(scope, ordinal), (key): Grown =>
					pipe(startBatch(root, key, spawn.input), (inner): Grown =>
						pipe(finishStep(key), (finish): Grown =>
							joined(inner, {
								rows: {
									...noRows,
									FanScope: [{ scope: key, root: root }],
									FanWithin: [{ scope: key, parent: scope, kind: "Batch", root: root }],
									FanAdmitted: [{ scope: key, root: root }],
									FanFinish: [{ scope: key, step: finish, root: root }],
									FanStartScope: [{ scope, ordinal: BigInt(ordinal), child: key, root }],
									FanBatchInput: [
										{ scope: key, root: root, batch: spawn.input.batch, size: spawn.input.size }
									]
								},
								steps: [{ step: finish, kind: "BatchFinish", scope: key, delay: atOnce }],
								timed: [],
								spawned: { steps: [], finishes: hasChildren(inner, key) ? [] : [finish] }
							})
						)
					)
				)
			),
			nothingGrown,
			joined
		)
	const readFanSquareInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.fanReadFanSquareInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ batch: found.batch, n: found.n }))
		})
	const readFanDustInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.fanReadFanDustInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ sweep: found.sweep }))
		})
	const readFanMopInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.fanReadFanMopInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ sweep: found.sweep }))
		})
	const readFanBatchInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.fanReadFanBatchInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ batch: found.batch, size: found.size }))
		})
	const readFanFanRunInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.fanReadFanFanRunInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ batch: found.batch, size: found.size }))
		})
	const readFanSweepInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.fanReadFanSweepInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ sweep: found.sweep }))
		})
	const readFanWantedInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.fanReadFanWantedInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ batch: found.batch, size: found.size }))
		})
	const pauseChains: PauseChains<(typeof FanPausable)["handles"][number]> = {
		taken: refusedOf<Laws>(["FanPaused"]),
		turns: h.coordinator.fanPauseTurns.once().pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		live: h.coordinator.fanPausedAll.once().pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		pause: (row) =>
			h.coordinator.fanPause
				.once({ params: {}, facts: { insert: { FanPaused: [row] } } })
				.pipe(settled, Effect.asVoid),
		resume: (row) =>
			h.coordinator.fanResume
				.once({ params: {}, facts: { insert: { FanResumed: [row] } } })
				.pipe(settled, Effect.asVoid)
	}
	const coordination: Ledger<never, typeof fanRostered>["coordination"] = {
		seatTurn: (seat) =>
			Option.match(rootKindOf(seat.kind), {
				onNone: () => Effect.succeedNone,
				onSome: (kind) =>
					h.coordinator.fanSeatTurn.once({ params: { kind, key: seat.key }, facts: {} }).pipe(
						settled,
						Effect.map((rows) =>
							Option.map(one(rows), (row) => ({
								kind: seat.kind,
								key: seat.key,
								turn: row.turn,
								scope: row.scope,
								at: row.at
							}))
						)
					)
			}),
		released: (turn) =>
			Option.match(rootKindOf(turn.kind), {
				onNone: () => Effect.succeed(false),
				onSome: (kind) =>
					h.coordinator.fanReleasedOf
						.once({ params: { kind, key: turn.key, turn: turn.turn }, facts: {} })
						.pipe(
							settled,
							Effect.map((rows) => Option.isSome(one(rows)))
						)
			}),
		exclusives: h.coordinator.fanExclusives.once().pipe(
			settled,
			Effect.map((rows) =>
				Arr.map(rowsOf(rows), (row) => ({
					kind: row.kind,
					key: row.key,
					turn: row.turn,
					scope: row.scope,
					at: row.at
				}))
			)
		),
		paused: pauseChains.live,
		holdExclusive: (row) =>
			h.coordinator.fanHoldExclusive
				.once({
					params: {},
					facts: {
						insert: {
							FanExclusive: Arr.flatMap(exclusiveTurnsOf([row]), (turn) => [
								{ ...turn, scope: row.scope, at: row.at }
							])
						}
					}
				})
				.pipe(settled, Effect.asVoid),
		exclusiveTaken: refusedOf<Laws>(["FanExclusive"]),
		releaseExclusive: (rows) =>
			h.coordinator.fanReleaseExclusive
				.once({ params: {}, facts: { insert: { FanReleased: exclusiveTurnsOf(rows) } } })
				.pipe(settled, Effect.asVoid),
		pause: (target) => Effect.flatMap(pausableOf(target), pauseIn(pauseChains)),
		resume: (target) => Effect.flatMap(pausableOf(target), resumeIn(pauseChains))
	}
	const request = {
		FanRun: (key: string, input: Parameters<(typeof fan.kinds)[2]["start"]>[0]) =>
			pipe(rootScope("Fan", "FanRun", key), (scope) =>
				pipe(
					h.den.fanRequestFanRun.once({
						params: {
							fanFanRunScope: scope,
							fanFanRunKey: key,
							fanFanRunFanScope: [{ scope, root: scope }],
							fanFanRunFanFanRunInput: [
								{ scope: scope, root: scope, batch: input.batch, size: input.size }
							],
							fanFanRunFanRequestedWith: codecTextsOf([
								...pipe(
									[{ scope: scope, root: scope, batch: input.batch, size: input.size }],
									Arr.flatMap((row) => [
										Result.succeed("FanFanRunInput"),
										fanFanRunInputTexts.batch(row.batch),
										fanFanRunInputTexts.size(row.size)
									])
								)
							]).pipe(
								Option.map((texts) => ({
									root: scope,
									fingerprint: fanFanRunHeading,
									input: inputDigest("Fan", "FanRun", texts)
								})),
								Option.toArray
							)
						},
						facts: {}
					}),
					settled,
					fresh,
					Effect.map((accepted) => ({ flow: fanRostered, scope, fresh: accepted }))
				)
			),
		Sweep: (key: string, input: Parameters<(typeof fan.kinds)[5]["start"]>[0]) =>
			pipe(rootScope("Fan", "Sweep", key), (scope) =>
				pipe(
					h.den.fanRequestSweep.once({
						params: {
							fanSweepScope: scope,
							fanSweepKey: key,
							fanSweepFanScope: [{ scope, root: scope }],
							fanSweepFanSweepInput: [{ scope: scope, root: scope, sweep: input.sweep }],
							fanSweepFanRequestedWith: codecTextsOf([
								...pipe(
									[{ scope: scope, root: scope, sweep: input.sweep }],
									Arr.flatMap((row) => [
										Result.succeed("FanSweepInput"),
										fanSweepInputTexts.sweep(row.sweep)
									])
								)
							]).pipe(
								Option.map((texts) => ({
									root: scope,
									fingerprint: fanSweepHeading,
									input: inputDigest("Fan", "Sweep", texts)
								})),
								Option.toArray
							)
						},
						facts: {}
					}),
					settled,
					fresh,
					Effect.map((accepted) => ({ flow: fanRostered, scope, fresh: accepted }))
				)
			)
	}
	const runners = {
		Square: runnerOf(
			fan.kinds[0],
			{
				input: ({ root, step }) => readFanSquareInput(root, step),
				read: () => h.commits.fanReadSquare.once().pipe(settled, Effect.flatMap(only)),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const recordedWeights = yield* Effect.forEach(done.rows.weights, (row) =>
							Effect.map(FanSquareReadWeightsText(row), (text) => ({
								row,
								digest: rowDigest("weights", text)
							}))
						)
						const uniqueWeights = Arr.dedupeWith(recordedWeights, (a, b) =>
							g.Sha256.equals(a.digest, b.digest)
						)
						const outcome = yield* settled(
							h.commits.fanCommitSquare.once({
								params: {},
								facts: {
									insert: {
										FanResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										FanDone: [{ step: done.turn.step, root: done.turn.root }],
										FanHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										FanSquareOutput: [
											{ step: done.turn.step, root: done.turn.root, square: done.output.square }
										],
										...g.recordsFacts(
											fanGraph,
											FanSquareReadWeightsRecords
										)(
											Arr.map(
												uniqueWeights,
												(found) => [{ digest: found.digest }, found.row] as const
											)
										),
										FanSquareReadWeights: Arr.map(recordedWeights, (found, ordinal) => ({
											step: done.turn.step,
											root: done.turn.root,
											ordinal: BigInt(ordinal),
											digest: found.digest
										}))
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.none()
		),
		Dust: runnerOf(
			fan.kinds[3],
			{
				input: ({ root, step }) => readFanDustInput(root, step),
				read: () => Effect.succeed({}),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.fanCommitDust.once({
								params: {},
								facts: {
									insert: {
										FanResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										FanDone: [{ step: done.turn.step, root: done.turn.root }],
										FanHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										FanDustOutput: [
											{ step: done.turn.step, root: done.turn.root, sweep: done.output.sweep }
										]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.none()
		),
		Mop: runnerOf(
			fan.kinds[4],
			{
				input: ({ root, step }) => readFanMopInput(root, step),
				read: () => Effect.succeed({}),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.fanCommitMop.once({
								params: {},
								facts: {
									insert: {
										FanResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										FanDone: [{ step: done.turn.step, root: done.turn.root }],
										FanHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										FanMopOutput: [
											{ step: done.turn.step, root: done.turn.root, sweep: done.output.sweep }
										]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.none()
		),
		BatchFinish: runnerOf(
			{
				name: "BatchFinish",
				uses: fan.kinds[1].finish.uses,
				retry: fan.kinds[1].finish.retry,
				waits: fan.kinds[1].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof fan.kinds)[1]["start"]>[0]
					readonly endings: Parameters<(typeof fan.kinds)[1]["finish"]["body"]>[1]
				}) => fan.kinds[1].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.fanStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readFanBatchInput(root, scope)
						if (Option.isNone(input)) {
							return Option.none()
						}
						const outputSquareRows = yield* h.den.fanOutputsBatchSquare
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputSquareRows = yield* h.den.fanInputsBatchSquare
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const failuresSquare = yield* h.den.fanFailuresBatchSquare
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputSquare = (child: (typeof inputSquareRows)[number]["step"]) =>
							Arr.findFirst(inputSquareRows, (row) => g.Sha256.equals(row.step, child)).pipe(
								Option.map((row) => ({ batch: row.batch, n: row.n })),
								held
							)
						const Square = [
							...(yield* Effect.forEach(outputSquareRows, (row) =>
								Effect.map(
									Effect.all({
										input: inputSquare(row.step),
										output: Effect.succeed({ square: row.square })
									}),
									(ended) => ({ _tag: "Done" as const, ...ended })
								)
							)),
							...(yield* Effect.forEach(failuresSquare, (failed) =>
								Effect.map(inputSquare(failed.step), (given) => ({
									_tag: "Failed" as const,
									input: given
								}))
							))
						]
						return Option.some({ input: input.value, endings: { Square } })
					}),
				read: () => Effect.succeed([]),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.fanCommitBatchFinish.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											FanResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
											FanDone: [{ step: done.turn.step, root: done.turn.root }],
											FanHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											FanBatchFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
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
			Option.some("Batch")
		),
		FanRunFinish: runnerOf(
			{
				name: "FanRunFinish",
				uses: fan.kinds[2].finish.uses,
				retry: fan.kinds[2].finish.retry,
				waits: fan.kinds[2].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof fan.kinds)[2]["start"]>[0]
					readonly endings: Parameters<(typeof fan.kinds)[2]["finish"]["body"]>[1]
				}) => fan.kinds[2].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.fanStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readFanFanRunInput(root, scope)
						if (Option.isNone(input)) {
							return Option.none()
						}
						const outputBatchRows = yield* h.den.fanOutputsFanRunBatch
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputBatchRows = yield* h.den.fanInputsFanRunBatch
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const failuresBatch = yield* h.den.fanFailuresFanRunBatch
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputBatch = (child: (typeof inputBatchRows)[number]["step"]) =>
							Arr.findFirst(inputBatchRows, (row) => g.Sha256.equals(row.step, child)).pipe(
								Option.map((row) => ({ batch: row.batch, size: row.size })),
								held
							)
						const Batch = [
							...(yield* Effect.forEach(outputBatchRows, (row) =>
								Effect.map(
									Effect.all({ input: inputBatch(row.step), output: Effect.succeed({}) }),
									(ended) => ({ _tag: "Done" as const, ...ended })
								)
							)),
							...(yield* Effect.forEach(failuresBatch, (failed) =>
								Effect.map(inputBatch(failed.step), (given) => ({
									_tag: "Failed" as const,
									input: given
								}))
							))
						]
						return Option.some({ input: input.value, endings: { Batch } })
					}),
				read: () => Effect.succeed([]),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.fanCommitFanRunFinish.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											FanResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
											FanDone: [{ step: done.turn.step, root: done.turn.root }],
											FanHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											FanFanRunFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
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
			Option.some("FanRun")
		),
		SweepFinish: runnerOf(
			{
				name: "SweepFinish",
				uses: fan.kinds[5].finish.uses,
				retry: fan.kinds[5].finish.retry,
				waits: fan.kinds[5].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof fan.kinds)[5]["start"]>[0]
					readonly endings: Parameters<(typeof fan.kinds)[5]["finish"]["body"]>[1]
				}) => fan.kinds[5].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.fanStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readFanSweepInput(root, scope)
						if (Option.isNone(input)) {
							return Option.none()
						}
						return Option.some({ input: input.value, endings: {} })
					}),
				read: () => Effect.succeed([]),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.fanCommitSweepFinish.once({
								params: {},
								facts: {
									insert: {
										FanResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										FanDone: [{ step: done.turn.step, root: done.turn.root }],
										FanHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										FanSweepFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("Sweep")
		),
		WantedFinish: runnerOf(
			{
				name: "WantedFinish",
				uses: fan.kinds[6].finish.uses,
				retry: fan.kinds[6].finish.retry,
				waits: fan.kinds[6].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof fan.kinds)[6]["start"]>[0]
					readonly endings: Parameters<(typeof fan.kinds)[6]["finish"]["body"]>[1]
				}) => fan.kinds[6].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.fanStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readFanWantedInput(root, scope)
						if (Option.isNone(input)) {
							return Option.none()
						}
						const outputBatchRows = yield* h.den.fanOutputsWantedBatch
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputBatchRows = yield* h.den.fanInputsWantedBatch
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const failuresBatch = yield* h.den.fanFailuresWantedBatch
							.once({ params: { root, scope }, facts: {} })
							.pipe(settled, Effect.map(rowsOf))
						const inputBatch = (child: (typeof inputBatchRows)[number]["step"]) =>
							Arr.findFirst(inputBatchRows, (row) => g.Sha256.equals(row.step, child)).pipe(
								Option.map((row) => ({ batch: row.batch, size: row.size })),
								held
							)
						const Batch = [
							...(yield* Effect.forEach(outputBatchRows, (row) =>
								Effect.map(
									Effect.all({ input: inputBatch(row.step), output: Effect.succeed({}) }),
									(ended) => ({ _tag: "Done" as const, ...ended })
								)
							)),
							...(yield* Effect.forEach(failuresBatch, (failed) =>
								Effect.map(inputBatch(failed.step), (given) => ({
									_tag: "Failed" as const,
									input: given
								}))
							))
						]
						return Option.some({ input: input.value, endings: { Batch } })
					}),
				read: () => Effect.succeed([]),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.fanCommitWantedFinish.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											FanResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
											FanDone: [{ step: done.turn.step, root: done.turn.root }],
											FanHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											FanWantedFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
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
			Option.some("Wanted")
		)
	}
	const roots: { readonly [K in (typeof FanRootKind)["handles"][number]]: RootRunner } = {
		FanRun: {
			window: fan.kinds[2].window,
			precondition: fan.kinds[2].precondition,
			exclusive: fan.kinds[2].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readFanFanRunInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startFanRun(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "FanRunFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof FanAdmitted>> = [
						...grown.rows.FanAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof FanFinish>> = [
						...grown.rows.FanFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.fanAdmit.once({
							params: { steps, root: scope },
							facts: {
								insert: {
									FanScope: grown.rows.FanScope,
									FanWithin: grown.rows.FanWithin,
									FanStartStep: grown.rows.FanStartStep,
									FanStartScope: grown.rows.FanStartScope,
									FanSquareInput: grown.rows.FanSquareInput,
									FanDustInput: grown.rows.FanDustInput,
									FanMopInput: grown.rows.FanMopInput,
									FanBatchInput: grown.rows.FanBatchInput,
									FanAdmitted: admitted,
									FanFinish: finishes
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
		Sweep: {
			window: fan.kinds[5].window,
			precondition: fan.kinds[5].precondition,
			exclusive: fan.kinds[5].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readFanSweepInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startSweep(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "SweepFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof FanAdmitted>> = [
						...grown.rows.FanAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof FanFinish>> = [
						...grown.rows.FanFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.fanAdmit.once({
							params: { steps, root: scope },
							facts: {
								insert: {
									FanScope: grown.rows.FanScope,
									FanWithin: grown.rows.FanWithin,
									FanStartStep: grown.rows.FanStartStep,
									FanStartScope: grown.rows.FanStartScope,
									FanSquareInput: grown.rows.FanSquareInput,
									FanDustInput: grown.rows.FanDustInput,
									FanMopInput: grown.rows.FanMopInput,
									FanBatchInput: grown.rows.FanBatchInput,
									FanAdmitted: admitted,
									FanFinish: finishes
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
		Wanted: {
			window: fan.kinds[6].window,
			precondition: fan.kinds[6].precondition,
			exclusive: fan.kinds[6].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readFanWantedInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startWanted(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "WantedFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof FanAdmitted>> = [
						...grown.rows.FanAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof FanFinish>> = [
						...grown.rows.FanFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.fanAdmit.once({
							params: { steps, root: scope },
							facts: {
								insert: {
									FanScope: grown.rows.FanScope,
									FanWithin: grown.rows.FanWithin,
									FanStartStep: grown.rows.FanStartStep,
									FanStartScope: grown.rows.FanStartScope,
									FanSquareInput: grown.rows.FanSquareInput,
									FanDustInput: grown.rows.FanDustInput,
									FanMopInput: grown.rows.FanMopInput,
									FanBatchInput: grown.rows.FanBatchInput,
									FanAdmitted: admitted,
									FanFinish: finishes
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
	const ledger: Ledger<FlowNeeds<typeof fan>, typeof fanRostered> = {
		flow: fanRostered,
		lost: refusedOf<Laws>([
			"FanResult",
			"FanHeld",
			"FanRetry",
			"FanFenced",
			"FanAdmitted",
			"FanStep",
			"FanClaimOfStep",
			"FanClaimAfterEnd"
		]),
		seatTaken: refusedOf<Laws>(["FanLive"]),
		now: h.den.fanNow.once().pipe(settled, Effect.flatMap(readingOf)),
		reading: (environment) =>
			h.den.fanReading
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
							h.coordinator.fanPromoteFirst.once({
								params: {
									environment: mintEnvironment(host.environment),
									deployment: mintDeployment(host.deployment)
								},
								facts: {}
							})
						),
					onSome: (after) =>
						settled(
							h.coordinator.fanPromoteAfter.once({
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
		authenticated: h.commits.fanAuthenticated.once().pipe(settled, Effect.asVoid),
		holds: h.den.fanHolds.once().pipe(settled, Effect.map(rowsOf)),
		stepOf: (at) =>
			h.den.fanStepOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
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
			h.den.fanResultOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.outcome))
			),
		heldOf: (at) =>
			h.den.fanHeldOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.attempt))
			),
		claimsOf: (at) =>
			h.den.fanClaimsOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		retriesOf: (at) =>
			h.den.fanRetriesOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		fencedOf: (at) =>
			h.den.fanFencedOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		scopeOf: ({ root, scope }) =>
			Effect.gen(function* () {
				if (!g.Sha256.equals(root, scope)) {
					const within = yield* h.den.fanWithinOf
						.once({ params: { root, scope }, facts: {} })
						.pipe(settled, Effect.map(one))
					return Option.map(within, (w): ScopeView => ({
						place: "child",
						scope,
						kind: w.kind,
						parent: w.parent
					}))
				}
				const standing = yield* h.den.fanRootOf
					.once({ params: { root }, facts: {} })
					.pipe(settled, Effect.map(one))
				if (Option.isNone(standing)) {
					return Option.none()
				}
				const admitted = yield* h.den.fanAdmittedOf
					.once({ params: { root, scope }, facts: {} })
					.pipe(settled, Effect.map(one))
				const skipped = yield* h.den.fanSkippedOf
					.once({ params: { root, scope }, facts: {} })
					.pipe(settled, Effect.map(one))
				const key = yield* h.den.fanExclusiveKeyOf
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
					exclusive: Option.map(key, (k) => k.id),
					runner: roots[standing.value.kind]
				})
			}),
		unended: ({ root, scope }) =>
			Effect.flatMap(
				h.den.fanUnendedSteps.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
				(steps) =>
					steps
						? Effect.succeed(true)
						: h.den.fanOpenChildren.once({ params: { root, scope }, facts: {} }).pipe(settled, any)
			),
		finished: ({ root, scope }) =>
			h.den.fanFinished.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		busy: Effect.succeed([]),
		awaits: [],
		awaiting: () => Effect.succeed(false),
		ready: Effect.succeed([]),
		claim: (row) =>
			h.den.fanClaim
				.once({
					params: { budget: row.budget },
					facts: {
						insert: {
							FanClaim: [{ step: row.step, root: row.root, holds: holdsOf(row.seats) }],
							FanEnded: row.lapsed
						}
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
				h.den.fanRetry.once({
					params: {
						step: row.step,
						attempt: row.attempt,
						delay: row.delay,
						why: row.why,
						root: row.root
					},
					facts: {
						insert: { FanEnded: [{ step: row.step, root: row.root, attempt: row.attempt }] }
					}
				})
			),
		fence: (row) =>
			settled(
				h.den.fanFence.once({
					params: {},
					facts: {
						insert: {
							FanEnded: [{ step: row.step, root: row.root, attempt: row.attempt }],
							FanFenced: [row]
						}
					}
				})
			),
		refuse: ({ step, root, attempt }, law) =>
			settled(
				h.den.fanRefuse.once({
					params: {},
					facts: {
						insert: {
							FanResult: [{ step, root, outcome: "failed" }],
							FanFailed: [{ step, root }],
							FanHeld: [{ step, root, attempt }],
							FanRefusal: [{ step, root, law }]
						}
					}
				})
			),
		skip: (scope, by) =>
			settled(
				h.den.fanSkip.once({
					params: {},
					facts: { insert: { FanSkipped: [{ scope, by, root: scope }] } }
				})
			),
		exhaust: ({ step, root, attempt }) =>
			settled(
				h.den.fanExhaust.once({
					params: {},
					facts: {
						insert: {
							FanResult: [{ step, root, outcome: "failed" }],
							FanFailed: [{ step, root }],
							FanHeld: [{ step, root, attempt }],
							FanExhausted: [{ step, root }]
						}
					}
				})
			),
		queueHead: (seat) =>
			h.den.fanQueueHead.once({ params: { id: seat.key, from: seat.from }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => ({ scope: row.root, at: row.at })))
			),
		finishedRoots: h.den.fanFinishedRoots.once().pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => row.scope))
		),
		retire: (root) => settled(h.retirer.fanRetire.once({ params: { root }, facts: {} })),
		snapshot: h.den.fanSnapshot.once().pipe(
			settled,
			Effect.flatMap((rows) =>
				Effect.map(only(rows), (read): Snapshot<FlowNeeds<typeof fan>> => {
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
										exclusive: Option.map(
											Arr.findFirst(read.keys, (k) => g.Sha256.equals(k.scope, scope)),
											(k) => k.id
										),
										runner: roots[o.kind]
									}
								],
								onNone: () =>
									Arr.findFirst(read.withins, (w) => g.Sha256.equals(w.scope, scope)).pipe(
										Option.toArray,
										Arr.map((w): ScopeView => ({
											place: "child",
											scope,
											kind: w.kind,
											parent: w.parent
										}))
									)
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
						holds: read.holds,
						exclusives: read.exclusives,
						paused: Arr.map(read.paused, (row) => row.target),
						busy: [],
						awaiting: []
					}
				})
			)
		),
		changes: Stream.mergeAll(
			[
				signals(h.den.fanPending.watch()),
				signals(h.den.fanRequested.watch()),
				signals(h.den.fanRunning.watch()),
				signals(h.den.fanHolds.watch()),
				signals(h.coordinator.fanExclusives.watch()),
				signals(h.coordinator.fanPausedAll.watch())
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
