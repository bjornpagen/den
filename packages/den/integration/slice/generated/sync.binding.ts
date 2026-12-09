import { mintDeployment, mintEnvironment } from "@bjornpagen/den/lower/keys"
import {
	any,
	committedFacts,
	dueOf,
	exclusiveRows,
	fresh,
	one,
	only,
	readingOf,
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
	startedStep
} from "@bjornpagen/den/runtime/identity"
import type {
	FlowNeeds,
	ExclusiveTurn,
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
/** The ledger port of the flow Sync over its served programs; `den generate` writes it, and nothing edits it. */
import * as g from "@bjornpagen/grizzle"
import * as gCompile from "@bjornpagen/grizzle/compile"
import type * as gRuntime from "@bjornpagen/grizzle/runtime"
import { Array as Arr, Effect, Option, pipe, Result, Stream } from "effect"
import type { App } from "#integration/slice/app.ts"
import { sync } from "#integration/slice/flows.ts"
import {
	syncRostered,
	SyncRootKind,
	SyncPausable,
	SyncSyncRunInput,
	SyncGoldInput
} from "#integration/slice/generated/sync.fragment.ts"
import type {
	SyncScope,
	SyncAdmitted,
	SyncFinish,
	SyncStartStep,
	SyncCopyInput,
	SyncBuildInput,
	SyncKind
} from "#integration/slice/generated/sync.fragment.ts"
import type {
	syncDenPrograms,
	syncCoordinatorPrograms,
	syncRetirerPrograms,
	syncCommitPrograms
} from "#integration/slice/generated/sync.programs.ts"

/** The names the app's schema declares for its laws, which every name the port reads a refusal by is one of. */
type Laws = g.LawNameOf<typeof App>

/** The codec text of each declared field of SyncSyncRunInput, a request's input row, bound once (grizzle's codecText). */
const syncSyncRunInputTexts = Object.freeze({
	relation: gCompile.codecText(SyncSyncRunInput.fields.relation),
	run: gCompile.codecText(SyncSyncRunInput.fields.run)
})
/** The codec text of each declared field of SyncGoldInput, a request's input row, bound once (grizzle's codecText). */
const syncGoldInputTexts = Object.freeze({ build: gCompile.codecText(SyncGoldInput.fields.build) })
/** The fingerprint of root kind SyncRun's input heading, taken once. */
const syncSyncRunHeading = inputFingerprint(
	'54:16:SyncSyncRunInput16:8:relation4:Text13:3:run6:g.int8238:6:digest226:[...pipe([{ scope: scope, root: scope, relation: input.relation, run: input.run }], Arr.flatMap((row) => [Result.succeed("SyncSyncRunInput"), syncSyncRunInputTexts.relation(row.relation), syncSyncRunInputTexts.run(row.run)]))]'
)
/** The fingerprint of root kind Gold's input heading, taken once. */
const syncGoldHeading = inputFingerprint(
	'53:13:SyncGoldInput34:5:build24:8:contract11:BuildNumber168:6:digest156:[...pipe([{ scope: scope, root: scope, build: input.build }], Arr.flatMap((row) => [Result.succeed("SyncGoldInput"), syncGoldInputTexts.build(row.build)]))]'
)

/** The handles the ledger calls: den's role's, its coordinator role's, and the app role's commits, from whichever logins serve them. */
export interface SyncHandles {
	readonly den: {
		readonly [K in keyof typeof syncDenPrograms]: gRuntime.MemberHandle<(typeof syncDenPrograms)[K]>
	}
	readonly coordinator: {
		readonly [K in keyof typeof syncCoordinatorPrograms]: gRuntime.MemberHandle<
			(typeof syncCoordinatorPrograms)[K]
		>
	}
	readonly retirer: {
		readonly [K in keyof typeof syncRetirerPrograms]: gRuntime.MemberHandle<
			(typeof syncRetirerPrograms)[K]
		>
	}
	readonly commits: {
		readonly [K in keyof typeof syncCommitPrograms]: gRuntime.MemberHandle<
			(typeof syncCommitPrograms)[K]
		>
	}
}

interface Rows {
	readonly SyncScope: ReadonlyArray<g.Addition<typeof SyncScope>>
	readonly SyncAdmitted: ReadonlyArray<g.Addition<typeof SyncAdmitted>>
	readonly SyncFinish: ReadonlyArray<g.Addition<typeof SyncFinish>>
	readonly SyncStartStep: ReadonlyArray<g.Addition<typeof SyncStartStep>>
	readonly SyncCopyInput: ReadonlyArray<g.Addition<typeof SyncCopyInput>>
	readonly SyncBuildInput: ReadonlyArray<g.Addition<typeof SyncBuildInput>>
}

/** What a call grows: the rows it inserts, the steps it spawns by when each is due, which the database writes, and what it spawned. */
interface Grown extends SpawnRows<(typeof SyncKind)["handles"][number]> {
	readonly rows: Rows
	readonly spawned: Spawned
}

const rootKindOf = (name: string): Option.Option<(typeof SyncRootKind)["handles"][number]> =>
	Arr.findFirst(SyncRootKind.handles, (handle) => handle === name)
const pausableOf = (
	target: string
): Effect.Effect<(typeof SyncPausable)["handles"][number], UnknownPauseTarget> =>
	Arr.findFirst(SyncPausable.handles, (handle) => handle === target).pipe(
		Effect.fromOption,
		Effect.mapError(() => new UnknownPauseTarget({ flow: syncRostered, target }))
	)
const exclusiveTurnsOf = (turns: ReadonlyArray<ExclusiveTurn>) =>
	Arr.flatMap(turns, (turn) =>
		rootKindOf(turn.kind).pipe(
			Option.map((kind) => ({ kind, key: turn.key, turn: turn.turn })),
			Option.toArray
		)
	)

/** The ledger of the flow Sync over its handles, with the requests of the roots den requests. */
export const syncLedger = (h: SyncHandles) => {
	const noRows: Rows = {
		SyncScope: [],
		SyncAdmitted: [],
		SyncFinish: [],
		SyncStartStep: [],
		SyncCopyInput: [],
		SyncBuildInput: []
	}
	const nothingGrown: Grown = {
		rows: noRows,
		steps: [],
		timed: [],
		spawned: { steps: [], finishes: [] }
	}
	const hasChildren = (grown: Grown, scope: g.Sha256): boolean =>
		Arr.some(grown.rows.SyncStartStep, (s) => g.Sha256.equals(s.scope, scope))
	const joined = (a: Grown, b: Grown): Grown => ({
		rows: {
			SyncScope: [...a.rows.SyncScope, ...b.rows.SyncScope],
			SyncAdmitted: [...a.rows.SyncAdmitted, ...b.rows.SyncAdmitted],
			SyncFinish: [...a.rows.SyncFinish, ...b.rows.SyncFinish],
			SyncStartStep: [...a.rows.SyncStartStep, ...b.rows.SyncStartStep],
			SyncCopyInput: [...a.rows.SyncCopyInput, ...b.rows.SyncCopyInput],
			SyncBuildInput: [...a.rows.SyncBuildInput, ...b.rows.SyncBuildInput]
		},
		steps: [...a.steps, ...b.steps],
		timed: [...a.timed, ...b.timed],
		spawned: {
			steps: [...a.spawned.steps, ...b.spawned.steps],
			finishes: [...a.spawned.finishes, ...b.spawned.finishes]
		}
	})
	const startSyncRun = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof sync.kinds)[1]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(sync.kinds[1].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						SyncStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						SyncCopyInput: [
							{ step: key, root: root, relation: spawn.input.relation, run: spawn.input.run }
						]
					},
					...spawnedOf(
						{ step: key, kind: "Copy", scope: scope },
						dueOf(sync.kinds[0].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const startGold = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof sync.kinds)[3]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(sync.kinds[3].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						SyncStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						SyncBuildInput: [{ step: key, root: root, build: spawn.input.build }]
					},
					...spawnedOf(
						{ step: key, kind: "Build", scope: scope },
						dueOf(sync.kinds[2].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const readSyncCopyInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.syncReadSyncCopyInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ relation: found.relation, run: found.run }))
		})
	const readSyncBuildInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.syncReadSyncBuildInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ build: found.build }))
		})
	const readSyncSyncRunInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.syncReadSyncSyncRunInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ relation: found.relation, run: found.run }))
		})
	const readSyncGoldInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.syncReadSyncGoldInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ build: found.build }))
		})
	const pauseChains: PauseChains<(typeof SyncPausable)["handles"][number]> = {
		taken: refusedOf<Laws>(["SyncPaused"]),
		turns: h.coordinator.syncPauseTurns.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		live: h.coordinator.syncPausedAll.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		pause: (row) =>
			h.coordinator.syncPause
				.once({ params: {}, facts: { insert: { SyncPaused: [row] } } })
				.pipe(settled, Effect.asVoid),
		resume: (row) =>
			h.coordinator.syncResume
				.once({ params: {}, facts: { insert: { SyncResumed: [row] } } })
				.pipe(settled, Effect.asVoid)
	}
	const coordination: Ledger<never, typeof syncRostered>["coordination"] = {
		seatTurn: (seat) =>
			Option.match(rootKindOf(seat.kind), {
				onNone: () => Effect.succeedNone,
				onSome: (kind) =>
					h.coordinator.syncSeatTurn.once({ params: { kind, key: seat.key }, facts: {} }).pipe(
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
					h.coordinator.syncReleasedOf
						.once({ params: { kind, key: turn.key, turn: turn.turn }, facts: {} })
						.pipe(
							settled,
							Effect.map((rows) => Option.isSome(one(rows)))
						)
			}),
		exclusives: h.coordinator.syncExclusives.once({ params: {}, facts: {} }).pipe(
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
			h.coordinator.syncHoldExclusive
				.once({
					params: {},
					facts: {
						insert: {
							SyncExclusive: Arr.flatMap(exclusiveTurnsOf([row]), (turn) => [
								{ ...turn, scope: row.scope, at: row.at }
							])
						}
					}
				})
				.pipe(settled, Effect.asVoid),
		exclusiveTaken: refusedOf<Laws>(["SyncExclusive"]),
		releaseExclusive: (rows) =>
			h.coordinator.syncReleaseExclusive
				.once({ params: {}, facts: { insert: { SyncReleased: exclusiveTurnsOf(rows) } } })
				.pipe(settled, Effect.asVoid),
		pause: (target) => Effect.flatMap(pausableOf(target), pauseIn(pauseChains)),
		resume: (target) => Effect.flatMap(pausableOf(target), resumeIn(pauseChains))
	}
	const busyOf = (read: { readonly busyChain: ReadonlyArray<unknown> }): ReadonlyArray<string> =>
		Arr.filter(["Chain"] as const, (flow) => Arr.isReadonlyArrayNonEmpty(read[`busy${flow}`]))
	const request = {
		SyncRun: (key: string, input: Parameters<(typeof sync.kinds)[1]["start"]>[0]) =>
			pipe(rootScope("Sync", "SyncRun", key), (scope) =>
				pipe(exclusiveRows("Sync", "SyncRun", sync.kinds[1].exclusive, input, scope), (keys) =>
					pipe(
						h.den.syncRequestSyncRun.once({
							params: {
								syncSyncRunScope: scope,
								syncSyncRunKey: key,
								syncSyncRunSyncScope: [{ scope, root: scope }],
								syncSyncRunSyncExclusiveKey: Arr.map(keys, (k) => ({ ...k, root: scope })),
								syncSyncRunSyncSyncRunInput: [
									{ scope: scope, root: scope, relation: input.relation, run: input.run }
								],
								syncSyncRunSyncRequestedWith: codecTextsOf([
									...pipe(
										[{ scope: scope, root: scope, relation: input.relation, run: input.run }],
										Arr.flatMap((row) => [
											Result.succeed("SyncSyncRunInput"),
											syncSyncRunInputTexts.relation(row.relation),
											syncSyncRunInputTexts.run(row.run)
										])
									)
								]).pipe(
									Option.map((texts) => ({
										root: scope,
										fingerprint: syncSyncRunHeading,
										input: inputDigest("Sync", "SyncRun", texts)
									})),
									Option.toArray
								)
							},
							facts: {}
						}),
						settled,
						fresh,
						Effect.map((accepted) => ({ flow: syncRostered, scope, fresh: accepted }))
					)
				)
			),
		Gold: (key: string, input: Parameters<(typeof sync.kinds)[3]["start"]>[0]) =>
			pipe(rootScope("Sync", "Gold", key), (scope) =>
				pipe(exclusiveRows("Sync", "Gold", sync.kinds[3].exclusive, input, scope), (keys) =>
					pipe(
						h.den.syncRequestGold.once({
							params: {
								syncGoldScope: scope,
								syncGoldKey: key,
								syncGoldSyncScope: [{ scope, root: scope }],
								syncGoldSyncExclusiveKey: Arr.map(keys, (k) => ({ ...k, root: scope })),
								syncGoldSyncGoldInput: [{ scope: scope, root: scope, build: input.build }],
								syncGoldSyncRequestedWith: codecTextsOf([
									...pipe(
										[{ scope: scope, root: scope, build: input.build }],
										Arr.flatMap((row) => [
											Result.succeed("SyncGoldInput"),
											syncGoldInputTexts.build(row.build)
										])
									)
								]).pipe(
									Option.map((texts) => ({
										root: scope,
										fingerprint: syncGoldHeading,
										input: inputDigest("Sync", "Gold", texts)
									})),
									Option.toArray
								)
							},
							facts: {}
						}),
						settled,
						fresh,
						Effect.map((accepted) => ({ flow: syncRostered, scope, fresh: accepted }))
					)
				)
			)
	}
	const runners = {
		Copy: runnerOf(
			sync.kinds[0],
			{
				input: ({ root, step }) => readSyncCopyInput(root, step),
				read: () => Effect.succeed({}),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.syncCommitCopy.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											SyncResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
											SyncDone: [{ step: done.turn.step, root: done.turn.root }],
											SyncHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											SyncCopyOutput: [
												{ step: done.turn.step, root: done.turn.root, run: done.output.run }
											]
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
		Build: runnerOf(
			sync.kinds[2],
			{
				input: ({ root, step }) => readSyncBuildInput(root, step),
				read: () => Effect.succeed({}),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.syncCommitBuild.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											SyncResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
											SyncDone: [{ step: done.turn.step, root: done.turn.root }],
											SyncHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											SyncBuildOutput: [
												{ step: done.turn.step, root: done.turn.root, build: done.output.build }
											]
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
		SyncRunFinish: runnerOf(
			{
				name: "SyncRunFinish",
				uses: sync.kinds[1].finish.uses,
				retry: sync.kinds[1].finish.retry,
				waits: sync.kinds[1].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof sync.kinds)[1]["start"]>[0]
					readonly endings: Parameters<(typeof sync.kinds)[1]["finish"]["body"]>[1]
				}) => sync.kinds[1].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.syncStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readSyncSyncRunInput(root, scope)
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
							h.commits.syncCommitSyncRunFinish.once({
								params: {},
								facts: {
									insert: {
										SyncResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										SyncDone: [{ step: done.turn.step, root: done.turn.root }],
										SyncHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										SyncSyncRunFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("SyncRun")
		),
		GoldFinish: runnerOf(
			{
				name: "GoldFinish",
				uses: sync.kinds[3].finish.uses,
				retry: sync.kinds[3].finish.retry,
				waits: sync.kinds[3].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof sync.kinds)[3]["start"]>[0]
					readonly endings: Parameters<(typeof sync.kinds)[3]["finish"]["body"]>[1]
				}) => sync.kinds[3].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.syncStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readSyncGoldInput(root, scope)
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
							h.commits.syncCommitGoldFinish.once({
								params: {},
								facts: {
									insert: {
										SyncResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										SyncDone: [{ step: done.turn.step, root: done.turn.root }],
										SyncHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										SyncGoldFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("Gold")
		)
	}
	const roots: { readonly [K in (typeof SyncRootKind)["handles"][number]]: RootRunner } = {
		SyncRun: {
			window: sync.kinds[1].window,
			precondition: sync.kinds[1].precondition,
			exclusive: sync.kinds[1].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readSyncSyncRunInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startSyncRun(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "SyncRunFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof SyncAdmitted>> = [
						...grown.rows.SyncAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof SyncFinish>> = [
						...grown.rows.SyncFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.syncAdmit.once({
							params: { steps, root: scope },
							facts: {
								insert: {
									SyncScope: grown.rows.SyncScope,
									SyncStartStep: grown.rows.SyncStartStep,
									SyncCopyInput: grown.rows.SyncCopyInput,
									SyncBuildInput: grown.rows.SyncBuildInput,
									SyncAdmitted: admitted,
									SyncFinish: finishes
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
		Gold: {
			window: sync.kinds[3].window,
			precondition: sync.kinds[3].precondition,
			exclusive: sync.kinds[3].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readSyncGoldInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startGold(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "GoldFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof SyncAdmitted>> = [
						...grown.rows.SyncAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof SyncFinish>> = [
						...grown.rows.SyncFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.syncAdmit.once({
							params: { steps, root: scope },
							facts: {
								insert: {
									SyncScope: grown.rows.SyncScope,
									SyncStartStep: grown.rows.SyncStartStep,
									SyncCopyInput: grown.rows.SyncCopyInput,
									SyncBuildInput: grown.rows.SyncBuildInput,
									SyncAdmitted: admitted,
									SyncFinish: finishes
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
	const ledger: Ledger<FlowNeeds<typeof sync>, typeof syncRostered> = {
		flow: syncRostered,
		lost: refusedOf<Laws>([
			"SyncResult",
			"SyncHeld",
			"SyncRetry",
			"SyncFenced",
			"SyncAdmitted",
			"SyncStep",
			"SyncClaimOfStep",
			"SyncClaimAfterEnd"
		]),
		seatTaken: () => false,
		now: h.den.syncNow.once({ params: {}, facts: {} }).pipe(settled, Effect.flatMap(readingOf)),
		reading: (environment) =>
			h.den.syncReading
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
							h.coordinator.syncPromoteFirst.once({
								params: {
									environment: mintEnvironment(host.environment),
									deployment: mintDeployment(host.deployment)
								},
								facts: {}
							})
						),
					onSome: (after) =>
						settled(
							h.coordinator.syncPromoteAfter.once({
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
		authenticated: h.commits.syncAuthenticated
			.once({ params: {}, facts: {} })
			.pipe(settled, Effect.asVoid),
		holds: Effect.succeed([]),
		stepOf: (at) =>
			h.den.syncStepOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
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
			h.den.syncResultOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.outcome))
			),
		heldOf: (at) =>
			h.den.syncHeldOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.attempt))
			),
		claimsOf: (at) =>
			h.den.syncClaimsOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		retriesOf: (at) =>
			h.den.syncRetriesOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		fencedOf: (at) =>
			h.den.syncFencedOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		scopeOf: ({ root, scope }) =>
			Effect.gen(function* () {
				if (!g.Sha256.equals(root, scope)) {
					return Option.none()
				}
				const standing = yield* h.den.syncRootOf
					.once({ params: { root }, facts: {} })
					.pipe(settled, Effect.map(one))
				if (Option.isNone(standing)) {
					return Option.none()
				}
				const admitted = yield* h.den.syncAdmittedOf
					.once({ params: { root, scope }, facts: {} })
					.pipe(settled, Effect.map(one))
				const skipped = yield* h.den.syncSkippedOf
					.once({ params: { root, scope }, facts: {} })
					.pipe(settled, Effect.map(one))
				const key = yield* h.den.syncExclusiveKeyOf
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
			h.den.syncUnendedSteps.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		finished: ({ root, scope }) =>
			h.den.syncFinished.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		busy: h.den.syncBusy.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.flatMap((rows) => Effect.map(only(rows), busyOf))
		),
		awaits: [],
		awaiting: () => Effect.succeed(false),
		ready: Effect.succeed([]),
		claim: (row) =>
			h.den.syncClaim
				.once({
					params: { budget: row.budget },
					facts: {
						insert: { SyncClaim: [{ step: row.step, root: row.root }], SyncEnded: row.lapsed }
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
				h.den.syncRetry.once({
					params: {
						step: row.step,
						attempt: row.attempt,
						delay: row.delay,
						why: row.why,
						root: row.root
					},
					facts: {
						insert: { SyncEnded: [{ step: row.step, root: row.root, attempt: row.attempt }] }
					}
				})
			),
		fence: (row) =>
			settled(
				h.den.syncFence.once({
					params: {},
					facts: {
						insert: {
							SyncEnded: [{ step: row.step, root: row.root, attempt: row.attempt }],
							SyncFenced: [row]
						}
					}
				})
			),
		refuse: ({ step, root, attempt }, law) =>
			settled(
				h.den.syncRefuse.once({
					params: {},
					facts: {
						insert: {
							SyncResult: [{ step, root, outcome: "failed" }],
							SyncFailed: [{ step, root }],
							SyncHeld: [{ step, root, attempt }],
							SyncRefusal: [{ step, root, law }]
						}
					}
				})
			),
		skip: (scope, by) =>
			settled(
				h.den.syncSkip.once({
					params: {},
					facts: { insert: { SyncSkipped: [{ scope, by, root: scope }] } }
				})
			),
		exhaust: ({ step, root, attempt }) =>
			settled(
				h.den.syncExhaust.once({
					params: {},
					facts: {
						insert: {
							SyncResult: [{ step, root, outcome: "failed" }],
							SyncFailed: [{ step, root }],
							SyncHeld: [{ step, root, attempt }],
							SyncExhausted: [{ step, root }]
						}
					}
				})
			),
		queueHead: (seat) =>
			h.den.syncQueueHead.once({ params: { id: seat.key, from: seat.from }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => ({ scope: row.root, at: row.at })))
			),
		finishedRoots: h.den.syncFinishedRoots.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => row.scope))
		),
		retire: (root) => settled(h.retirer.syncRetire.once({ params: { root }, facts: {} })),
		snapshot: h.den.syncSnapshot.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.flatMap((rows) =>
				Effect.map(only(rows), (read): Snapshot<FlowNeeds<typeof sync>> => {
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
						exclusives: read.exclusives,
						paused: Arr.map(read.paused, (row) => row.target),
						busy: busyOf(read),
						awaiting: []
					}
				})
			)
		),
		changes: Stream.mergeAll(
			[
				signals(h.den.syncPending.watch({ params: {}, facts: {} })),
				signals(h.den.syncRequested.watch({ params: {}, facts: {} })),
				signals(h.den.syncRunning.watch({ params: {}, facts: {} })),
				signals(h.coordinator.syncExclusives.watch({ params: {}, facts: {} })),
				signals(h.coordinator.syncPausedAll.watch({ params: {}, facts: {} })),
				signals(h.den.syncBusyChain.watch({ params: {}, facts: {} }))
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
