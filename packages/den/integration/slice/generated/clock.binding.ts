import { mintDeployment, mintEnvironment, mintInstant } from "@bjornpagen/den/lower/keys"
import {
	any,
	committedFacts,
	derivedKey,
	dueOf,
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
	type Instant,
	rootScope,
	codecTextsOf,
	inputDigest,
	inputFingerprint,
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
/** The ledger port of the flow Clock over its served programs; `den generate` writes it, and nothing edits it. */
import * as g from "@bjornpagen/grizzle"
import * as gCompile from "@bjornpagen/grizzle/compile"
import type * as gRuntime from "@bjornpagen/grizzle/runtime"
import { Array as Arr, Brand, Effect, Option, pipe, Result, Stream } from "effect"
import type { App } from "#integration/slice/app.ts"
import { clock } from "#integration/slice/flows.ts"
import {
	clockRostered,
	ClockPausable,
	ClockSittingInput
} from "#integration/slice/generated/clock.fragment.ts"
import type {
	ClockScope,
	ClockAdmitted,
	ClockFinish,
	ClockStartStep,
	ClockChimeInput,
	ClockCloseInput,
	ClockKind,
	ClockRootKind
} from "#integration/slice/generated/clock.fragment.ts"
import type {
	clockDenPrograms,
	clockCoordinatorPrograms,
	clockRetirerPrograms,
	clockCommitPrograms
} from "#integration/slice/generated/clock.programs.ts"

/** The names the app's schema declares for its laws, which every name the port reads a refusal by is one of. */
type Laws = g.LawNameOf<typeof App>

/** The codec text of each declared field of ClockSittingInput, a request's input row, bound once (grizzle's codecText). */
const clockSittingInputTexts = Object.freeze({
	sitting: gCompile.codecText(ClockSittingInput.fields.sitting),
	deadline: gCompile.codecText(ClockSittingInput.fields.deadline)
})
/** The fingerprint of root kind Sitting's input heading, taken once. */
const clockSittingHeading = inputFingerprint(
	'64:17:ClockSittingInput15:7:sitting4:Text23:8:deadline10:DenInstant270:6:digest258:[...pipe([{ scope: scope, root: scope, sitting: input.sitting, deadline: mintInstant(input.deadline) }], Arr.flatMap((row) => [Result.succeed("ClockSittingInput"), clockSittingInputTexts.sitting(row.sitting), clockSittingInputTexts.deadline(row.deadline)]))]'
)

/** The handles the ledger calls: den's role's, its coordinator role's, and the app role's commits, from whichever logins serve them. */
export interface ClockHandles {
	readonly den: {
		readonly [K in keyof typeof clockDenPrograms]: gRuntime.MemberHandle<
			(typeof clockDenPrograms)[K]
		>
	}
	readonly coordinator: {
		readonly [K in keyof typeof clockCoordinatorPrograms]: gRuntime.MemberHandle<
			(typeof clockCoordinatorPrograms)[K]
		>
	}
	readonly retirer: {
		readonly [K in keyof typeof clockRetirerPrograms]: gRuntime.MemberHandle<
			(typeof clockRetirerPrograms)[K]
		>
	}
	readonly commits: {
		readonly [K in keyof typeof clockCommitPrograms]: gRuntime.MemberHandle<
			(typeof clockCommitPrograms)[K]
		>
	}
}

interface Rows {
	readonly ClockScope: ReadonlyArray<g.Addition<typeof ClockScope>>
	readonly ClockAdmitted: ReadonlyArray<g.Addition<typeof ClockAdmitted>>
	readonly ClockFinish: ReadonlyArray<g.Addition<typeof ClockFinish>>
	readonly ClockStartStep: ReadonlyArray<g.Addition<typeof ClockStartStep>>
	readonly ClockChimeInput: ReadonlyArray<g.Addition<typeof ClockChimeInput>>
	readonly ClockCloseInput: ReadonlyArray<g.Addition<typeof ClockCloseInput>>
}

/** What a call grows: the rows it inserts, the steps it spawns by when each is due, which the database writes, and what it spawned. */
interface Grown extends SpawnRows<(typeof ClockKind)["handles"][number]> {
	readonly rows: Rows
	readonly spawned: Spawned
}

const pausableOf = (
	target: string
): Effect.Effect<(typeof ClockPausable)["handles"][number], UnknownPauseTarget> =>
	Arr.findFirst(ClockPausable.handles, (handle) => handle === target).pipe(
		Effect.fromOption,
		Effect.mapError(() => new UnknownPauseTarget({ flow: clockRostered, target }))
	)

/** The ledger of the flow Clock over its handles, with the requests of the roots den requests. */
export const clockLedger = (h: ClockHandles) => {
	const noRows: Rows = {
		ClockScope: [],
		ClockAdmitted: [],
		ClockFinish: [],
		ClockStartStep: [],
		ClockChimeInput: [],
		ClockCloseInput: []
	}
	const nothingGrown: Grown = {
		rows: noRows,
		steps: [],
		timed: [],
		spawned: { steps: [], finishes: [] }
	}
	const hasChildren = (grown: Grown, scope: g.Sha256): boolean =>
		Arr.some(grown.rows.ClockStartStep, (s) => g.Sha256.equals(s.scope, scope))
	const joined = (a: Grown, b: Grown): Grown => ({
		rows: {
			ClockScope: [...a.rows.ClockScope, ...b.rows.ClockScope],
			ClockAdmitted: [...a.rows.ClockAdmitted, ...b.rows.ClockAdmitted],
			ClockFinish: [...a.rows.ClockFinish, ...b.rows.ClockFinish],
			ClockStartStep: [...a.rows.ClockStartStep, ...b.rows.ClockStartStep],
			ClockChimeInput: [...a.rows.ClockChimeInput, ...b.rows.ClockChimeInput],
			ClockCloseInput: [...a.rows.ClockCloseInput, ...b.rows.ClockCloseInput]
		},
		steps: [...a.steps, ...b.steps],
		timed: [...a.timed, ...b.timed],
		spawned: {
			steps: [...a.spawned.steps, ...b.spawned.steps],
			finishes: [...a.spawned.finishes, ...b.spawned.finishes]
		}
	})
	const startHourly = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof clock.kinds)[1]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(clock.kinds[1].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						ClockStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						ClockChimeInput: [
							{ step: key, root: root, hour: spawn.input.hour, bell: spawn.input.bell }
						]
					},
					...spawnedOf(
						{ step: key, kind: "Chime", scope: scope },
						dueOf(clock.kinds[0].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const startRechime = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof clock.kinds)[2]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(clock.kinds[2].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						ClockStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						ClockChimeInput: [
							{ step: key, root: root, hour: spawn.input.hour, bell: spawn.input.bell }
						]
					},
					...spawnedOf(
						{ step: key, kind: "Chime", scope: scope },
						dueOf(clock.kinds[0].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const startSitting = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof clock.kinds)[4]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(clock.kinds[4].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						ClockStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						ClockCloseInput: [
							{
								step: key,
								root: root,
								sitting: spawn.input.sitting,
								deadline: mintInstant(spawn.input.deadline)
							}
						]
					},
					...spawnedOf(
						{ step: key, kind: "Close", scope: scope },
						dueOf(clock.kinds[3].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const readClockChimeInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.clockReadClockChimeInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ hour: found.hour, bell: found.bell }))
		})
	const readClockCloseInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.clockReadClockCloseInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({
				sitting: found.sitting,
				deadline: Brand.nominal<bigint & Brand.Brand<"DenInstant">>()(found.deadline)
			}))
		})
	const readClockHourlyInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.clockReadClockHourlyInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ hour: found.hour, bell: found.bell }))
		})
	const readClockRechimeInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.clockReadClockRechimeInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ hour: found.hour, bell: found.bell }))
		})
	const readClockSittingInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.clockReadClockSittingInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({
				sitting: found.sitting,
				deadline: Brand.nominal<bigint & Brand.Brand<"DenInstant">>()(found.deadline)
			}))
		})
	const pauseChains: PauseChains<(typeof ClockPausable)["handles"][number]> = {
		taken: refusedOf<Laws>(["ClockPaused"]),
		turns: h.coordinator.clockPauseTurns.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		live: h.coordinator.clockPausedAll.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		pause: (row) =>
			h.coordinator.clockPause
				.once({ params: {}, facts: { insert: { ClockPaused: [row] } } })
				.pipe(settled, Effect.asVoid),
		resume: (row) =>
			h.coordinator.clockResume
				.once({ params: {}, facts: { insert: { ClockResumed: [row] } } })
				.pipe(settled, Effect.asVoid)
	}
	const coordination: Ledger<never, typeof clockRostered>["coordination"] = {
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
		Hourly: (
			key: Extract<(typeof clock.kinds)[1]["from"], { readonly kind: "derived" }>["key"]["Type"]
		) =>
			pipe(derivedKey(["at", "member"], key), (keyText) =>
				pipe(rootScope("Clock", "Hourly", keyText), (scope) =>
					pipe(
						h.den.clockRequestHourly.once({
							params: {
								clockHourlyScope: scope,
								clockHourlyKey: keyText,
								clockHourlyClockScope: [{ scope, root: scope }],
								clockHourlyKeyAt: key.at,
								clockHourlyKeyMember: key.member
							},
							facts: {}
						}),
						settled,
						fresh,
						Effect.map((accepted) => ({ flow: clockRostered, scope, fresh: accepted }))
					)
				)
			),
		Rechime: (
			key: Extract<(typeof clock.kinds)[2]["from"], { readonly kind: "derived" }>["key"]["Type"]
		) =>
			pipe(derivedKey(["hour", "bell"], key), (keyText) =>
				pipe(rootScope("Clock", "Rechime", keyText), (scope) =>
					pipe(
						h.den.clockRequestRechime.once({
							params: {
								clockRechimeScope: scope,
								clockRechimeKey: keyText,
								clockRechimeClockScope: [{ scope, root: scope }],
								clockRechimeKeyHour: key.hour,
								clockRechimeKeyBell: key.bell
							},
							facts: {}
						}),
						settled,
						fresh,
						Effect.map((accepted) => ({ flow: clockRostered, scope, fresh: accepted }))
					)
				)
			),
		Sitting: (key: string, input: Parameters<(typeof clock.kinds)[4]["start"]>[0]) =>
			pipe(rootScope("Clock", "Sitting", key), (scope) =>
				pipe(
					h.den.clockRequestSitting.once({
						params: {
							clockSittingScope: scope,
							clockSittingKey: key,
							clockSittingClockScope: [{ scope, root: scope }],
							clockSittingClockSittingInput: [
								{
									scope: scope,
									root: scope,
									sitting: input.sitting,
									deadline: mintInstant(input.deadline)
								}
							],
							clockSittingClockRequestedWith: codecTextsOf([
								...pipe(
									[
										{
											scope: scope,
											root: scope,
											sitting: input.sitting,
											deadline: mintInstant(input.deadline)
										}
									],
									Arr.flatMap((row) => [
										Result.succeed("ClockSittingInput"),
										clockSittingInputTexts.sitting(row.sitting),
										clockSittingInputTexts.deadline(row.deadline)
									])
								)
							]).pipe(
								Option.map((texts) => ({
									root: scope,
									fingerprint: clockSittingHeading,
									input: inputDigest("Clock", "Sitting", texts)
								})),
								Option.toArray
							)
						},
						facts: {}
					}),
					settled,
					fresh,
					Effect.map((accepted) => ({ flow: clockRostered, scope, fresh: accepted }))
				)
			)
	}
	const runners = {
		Chime: runnerOf(
			clock.kinds[0],
			{
				input: ({ root, step }) => readClockChimeInput(root, step),
				read: () => Effect.succeed({}),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.clockCommitChime.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											ClockResult: [
												{ step: done.turn.step, root: done.turn.root, outcome: "done" }
											],
											ClockDone: [{ step: done.turn.step, root: done.turn.root }],
											ClockHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											ClockChimeOutput: [
												{
													step: done.turn.step,
													root: done.turn.root,
													hour: done.output.hour,
													bell: done.output.bell
												}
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
		Close: runnerOf(
			clock.kinds[3],
			{
				input: ({ root, step }) => readClockCloseInput(root, step),
				read: () => Effect.succeed({}),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.clockCommitClose.once({
								params: {},
								facts: {
									insert: {
										ClockResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										ClockDone: [{ step: done.turn.step, root: done.turn.root }],
										ClockHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										ClockCloseOutput: [
											{
												step: done.turn.step,
												root: done.turn.root,
												sitting: done.output.sitting,
												deadline: mintInstant(done.output.deadline)
											}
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
		HourlyFinish: runnerOf(
			{
				name: "HourlyFinish",
				uses: clock.kinds[1].finish.uses,
				retry: clock.kinds[1].finish.retry,
				waits: clock.kinds[1].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof clock.kinds)[1]["start"]>[0]
					readonly endings: Parameters<(typeof clock.kinds)[1]["finish"]["body"]>[1]
				}) => clock.kinds[1].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.clockStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readClockHourlyInput(root, scope)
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
							h.commits.clockCommitHourlyFinish.once({
								params: {},
								facts: {
									insert: {
										ClockResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										ClockDone: [{ step: done.turn.step, root: done.turn.root }],
										ClockHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										ClockHourlyFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("Hourly")
		),
		RechimeFinish: runnerOf(
			{
				name: "RechimeFinish",
				uses: clock.kinds[2].finish.uses,
				retry: clock.kinds[2].finish.retry,
				waits: clock.kinds[2].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof clock.kinds)[2]["start"]>[0]
					readonly endings: Parameters<(typeof clock.kinds)[2]["finish"]["body"]>[1]
				}) => clock.kinds[2].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.clockStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readClockRechimeInput(root, scope)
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
							h.commits.clockCommitRechimeFinish.once({
								params: {},
								facts: {
									insert: {
										ClockResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										ClockDone: [{ step: done.turn.step, root: done.turn.root }],
										ClockHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										ClockRechimeFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("Rechime")
		),
		SittingFinish: runnerOf(
			{
				name: "SittingFinish",
				uses: clock.kinds[4].finish.uses,
				retry: clock.kinds[4].finish.retry,
				waits: clock.kinds[4].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof clock.kinds)[4]["start"]>[0]
					readonly endings: Parameters<(typeof clock.kinds)[4]["finish"]["body"]>[1]
				}) => clock.kinds[4].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.clockStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readClockSittingInput(root, scope)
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
							h.commits.clockCommitSittingFinish.once({
								params: {},
								facts: {
									insert: {
										ClockResult: [{ step: done.turn.step, root: done.turn.root, outcome: "done" }],
										ClockDone: [{ step: done.turn.step, root: done.turn.root }],
										ClockHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										ClockSittingFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("Sitting")
		)
	}
	const roots: { readonly [K in (typeof ClockRootKind)["handles"][number]]: RootRunner } = {
		Hourly: {
			window: clock.kinds[1].window,
			precondition: clock.kinds[1].precondition,
			exclusive: clock.kinds[1].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readClockHourlyInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startHourly(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "HourlyFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof ClockAdmitted>> = [
						...grown.rows.ClockAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof ClockFinish>> = [
						...grown.rows.ClockFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.clockAdmit.once({
							params: { steps, timed: grown.timed, root: scope },
							facts: {
								insert: {
									ClockScope: grown.rows.ClockScope,
									ClockStartStep: grown.rows.ClockStartStep,
									ClockChimeInput: grown.rows.ClockChimeInput,
									ClockCloseInput: grown.rows.ClockCloseInput,
									ClockAdmitted: admitted,
									ClockFinish: finishes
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
		Rechime: {
			window: clock.kinds[2].window,
			precondition: clock.kinds[2].precondition,
			exclusive: clock.kinds[2].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readClockRechimeInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startRechime(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "RechimeFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof ClockAdmitted>> = [
						...grown.rows.ClockAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof ClockFinish>> = [
						...grown.rows.ClockFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.clockAdmit.once({
							params: { steps, timed: grown.timed, root: scope },
							facts: {
								insert: {
									ClockScope: grown.rows.ClockScope,
									ClockStartStep: grown.rows.ClockStartStep,
									ClockChimeInput: grown.rows.ClockChimeInput,
									ClockCloseInput: grown.rows.ClockCloseInput,
									ClockAdmitted: admitted,
									ClockFinish: finishes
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
		Sitting: {
			window: clock.kinds[4].window,
			precondition: clock.kinds[4].precondition,
			exclusive: clock.kinds[4].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readClockSittingInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startSitting(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "SittingFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof ClockAdmitted>> = [
						...grown.rows.ClockAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof ClockFinish>> = [
						...grown.rows.ClockFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.clockAdmit.once({
							params: { steps, timed: grown.timed, root: scope },
							facts: {
								insert: {
									ClockScope: grown.rows.ClockScope,
									ClockStartStep: grown.rows.ClockStartStep,
									ClockChimeInput: grown.rows.ClockChimeInput,
									ClockCloseInput: grown.rows.ClockCloseInput,
									ClockAdmitted: admitted,
									ClockFinish: finishes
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
	const ledger: Ledger<FlowNeeds<typeof clock>, typeof clockRostered> = {
		flow: clockRostered,
		lost: refusedOf<Laws>([
			"ClockResult",
			"ClockHeld",
			"ClockRetry",
			"ClockFenced",
			"ClockAdmitted",
			"ClockStep",
			"ClockClaimOfStep",
			"ClockClaimAfterEnd"
		]),
		seatTaken: () => false,
		now: h.den.clockNow.once({ params: {}, facts: {} }).pipe(settled, Effect.flatMap(readingOf)),
		reading: (environment) =>
			h.den.clockReading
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
							h.coordinator.clockPromoteFirst.once({
								params: {
									environment: mintEnvironment(host.environment),
									deployment: mintDeployment(host.deployment)
								},
								facts: {}
							})
						),
					onSome: (after) =>
						settled(
							h.coordinator.clockPromoteAfter.once({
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
		authenticated: h.commits.clockAuthenticated
			.once({ params: {}, facts: {} })
			.pipe(settled, Effect.asVoid),
		holds: Effect.succeed([]),
		stepOf: (at) =>
			h.den.clockStepOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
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
			h.den.clockResultOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.outcome))
			),
		heldOf: (at) =>
			h.den.clockHeldOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.attempt))
			),
		claimsOf: (at) =>
			h.den.clockClaimsOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		retriesOf: (at) =>
			h.den.clockRetriesOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		fencedOf: (at) =>
			h.den.clockFencedOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		scopeOf: ({ root, scope }) =>
			Effect.gen(function* () {
				if (!g.Sha256.equals(root, scope)) {
					return Option.none()
				}
				const standing = yield* h.den.clockRootOf
					.once({ params: { root }, facts: {} })
					.pipe(settled, Effect.map(one))
				if (Option.isNone(standing)) {
					return Option.none()
				}
				const admitted = yield* h.den.clockAdmittedOf
					.once({ params: { root, scope }, facts: {} })
					.pipe(settled, Effect.map(one))
				const skipped = yield* h.den.clockSkippedOf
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
			h.den.clockUnendedSteps.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		finished: ({ root, scope }) =>
			h.den.clockFinished.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		busy: Effect.succeed([]),
		awaits: [],
		awaiting: () => Effect.succeed(false),
		ready: Effect.succeed([]),
		claim: (row) =>
			h.den.clockClaim
				.once({
					params: { budget: row.budget },
					facts: {
						insert: { ClockClaim: [{ step: row.step, root: row.root }], ClockEnded: row.lapsed }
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
				h.den.clockRetry.once({
					params: {
						step: row.step,
						attempt: row.attempt,
						delay: row.delay,
						why: row.why,
						root: row.root
					},
					facts: {
						insert: { ClockEnded: [{ step: row.step, root: row.root, attempt: row.attempt }] }
					}
				})
			),
		fence: (row) =>
			settled(
				h.den.clockFence.once({
					params: {},
					facts: {
						insert: {
							ClockEnded: [{ step: row.step, root: row.root, attempt: row.attempt }],
							ClockFenced: [row]
						}
					}
				})
			),
		refuse: ({ step, root, attempt }, law) =>
			settled(
				h.den.clockRefuse.once({
					params: {},
					facts: {
						insert: {
							ClockResult: [{ step, root, outcome: "failed" }],
							ClockFailed: [{ step, root }],
							ClockHeld: [{ step, root, attempt }],
							ClockRefusal: [{ step, root, law }]
						}
					}
				})
			),
		skip: (scope, by) =>
			settled(
				h.den.clockSkip.once({
					params: {},
					facts: { insert: { ClockSkipped: [{ scope, by, root: scope }] } }
				})
			),
		exhaust: ({ step, root, attempt }) =>
			settled(
				h.den.clockExhaust.once({
					params: {},
					facts: {
						insert: {
							ClockResult: [{ step, root, outcome: "failed" }],
							ClockFailed: [{ step, root }],
							ClockHeld: [{ step, root, attempt }],
							ClockExhausted: [{ step, root }]
						}
					}
				})
			),
		queueHead: () => Effect.succeedNone,
		finishedRoots: h.den.clockFinishedRoots.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => row.scope))
		),
		retire: (root) => settled(h.retirer.clockRetire.once({ params: { root }, facts: {} })),
		snapshot: h.den.clockSnapshot.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.flatMap((rows) =>
				Effect.map(only(rows), (read): Snapshot<FlowNeeds<typeof clock>> => {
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
				signals(h.den.clockPending.watch({ params: {}, facts: {} })),
				signals(h.den.clockRequested.watch({ params: {}, facts: {} })),
				signals(h.den.clockRunning.watch({ params: {}, facts: {} })),
				signals(h.coordinator.clockPausedAll.watch({ params: {}, facts: {} }))
			],
			{ concurrency: "unbounded" }
		),
		coordination,
		scheduled: [
			{
				kind: "Hourly",
				cron: clock.kinds[1].trigger.cron,
				request: (at: Instant) =>
					Effect.forEach(clock.kinds[1].trigger.members, (member) => request.Hourly({ at, member }))
			}
		]
	}
	return {
		ledger,
		request
	}
}
