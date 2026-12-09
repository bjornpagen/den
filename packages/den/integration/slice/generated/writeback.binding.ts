import { mintDeployment, mintEnvironment } from "@bjornpagen/den/lower/keys"
import {
	any,
	committedFacts,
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
/** The ledger port of the flow Writeback over its served programs; `den generate` writes it, and nothing edits it. */
import * as g from "@bjornpagen/grizzle"
import * as gCompile from "@bjornpagen/grizzle/compile"
import type * as gRuntime from "@bjornpagen/grizzle/runtime"
import { Array as Arr, Effect, Option, pipe, Result, Stream } from "effect"
import type { App } from "#integration/slice/app.ts"
import { writeback } from "#integration/slice/flows.ts"
import {
	writebackRostered,
	WritebackPausable,
	WritebackWritebackInput
} from "#integration/slice/generated/writeback.fragment.ts"
import type {
	WritebackScope,
	WritebackAdmitted,
	WritebackFinish,
	WritebackStartStep,
	WritebackDeliverInput,
	WritebackKind,
	WritebackRootKind
} from "#integration/slice/generated/writeback.fragment.ts"
import type {
	writebackDenPrograms,
	writebackCoordinatorPrograms,
	writebackRetirerPrograms,
	writebackCommitPrograms
} from "#integration/slice/generated/writeback.programs.ts"

/** The names the app's schema declares for its laws, which every name the port reads a refusal by is one of. */
type Laws = g.LawNameOf<typeof App>

/** The codec text of each declared field of WritebackWritebackInput, a request's input row, bound once (grizzle's codecText). */
const writebackWritebackInputTexts = Object.freeze({
	attempt: gCompile.codecText(WritebackWritebackInput.fields.attempt)
})
/** The fingerprint of root kind Writeback's input heading, taken once. */
const writebackWritebackHeading = inputFingerprint(
	'44:23:WritebackWritebackInput15:7:attempt4:Text196:6:digest184:[...pipe([{ scope: scope, root: scope, attempt: input.attempt }], Arr.flatMap((row) => [Result.succeed("WritebackWritebackInput"), writebackWritebackInputTexts.attempt(row.attempt)]))]'
)

/** The handles the ledger calls: den's role's, its coordinator role's, and the app role's commits, from whichever logins serve them. */
export interface WritebackHandles {
	readonly den: {
		readonly [K in keyof typeof writebackDenPrograms]: gRuntime.MemberHandle<
			(typeof writebackDenPrograms)[K]
		>
	}
	readonly coordinator: {
		readonly [K in keyof typeof writebackCoordinatorPrograms]: gRuntime.MemberHandle<
			(typeof writebackCoordinatorPrograms)[K]
		>
	}
	readonly retirer: {
		readonly [K in keyof typeof writebackRetirerPrograms]: gRuntime.MemberHandle<
			(typeof writebackRetirerPrograms)[K]
		>
	}
	readonly commits: {
		readonly [K in keyof typeof writebackCommitPrograms]: gRuntime.MemberHandle<
			(typeof writebackCommitPrograms)[K]
		>
	}
}

interface Rows {
	readonly WritebackScope: ReadonlyArray<g.Addition<typeof WritebackScope>>
	readonly WritebackAdmitted: ReadonlyArray<g.Addition<typeof WritebackAdmitted>>
	readonly WritebackFinish: ReadonlyArray<g.Addition<typeof WritebackFinish>>
	readonly WritebackStartStep: ReadonlyArray<g.Addition<typeof WritebackStartStep>>
	readonly WritebackDeliverInput: ReadonlyArray<g.Addition<typeof WritebackDeliverInput>>
}

/** What a call grows: the rows it inserts, the steps it spawns by when each is due, which the database writes, and what it spawned. */
interface Grown extends SpawnRows<(typeof WritebackKind)["handles"][number]> {
	readonly rows: Rows
	readonly spawned: Spawned
}

const pausableOf = (
	target: string
): Effect.Effect<(typeof WritebackPausable)["handles"][number], UnknownPauseTarget> =>
	Arr.findFirst(WritebackPausable.handles, (handle) => handle === target).pipe(
		Effect.fromOption,
		Effect.mapError(() => new UnknownPauseTarget({ flow: writebackRostered, target }))
	)

/** The ledger of the flow Writeback over its handles, with the requests of the roots den requests. */
export const writebackLedger = (h: WritebackHandles) => {
	const noRows: Rows = {
		WritebackScope: [],
		WritebackAdmitted: [],
		WritebackFinish: [],
		WritebackStartStep: [],
		WritebackDeliverInput: []
	}
	const nothingGrown: Grown = {
		rows: noRows,
		steps: [],
		timed: [],
		spawned: { steps: [], finishes: [] }
	}
	const hasChildren = (grown: Grown, scope: g.Sha256): boolean =>
		Arr.some(grown.rows.WritebackStartStep, (s) => g.Sha256.equals(s.scope, scope))
	const joined = (a: Grown, b: Grown): Grown => ({
		rows: {
			WritebackScope: [...a.rows.WritebackScope, ...b.rows.WritebackScope],
			WritebackAdmitted: [...a.rows.WritebackAdmitted, ...b.rows.WritebackAdmitted],
			WritebackFinish: [...a.rows.WritebackFinish, ...b.rows.WritebackFinish],
			WritebackStartStep: [...a.rows.WritebackStartStep, ...b.rows.WritebackStartStep],
			WritebackDeliverInput: [...a.rows.WritebackDeliverInput, ...b.rows.WritebackDeliverInput]
		},
		steps: [...a.steps, ...b.steps],
		timed: [...a.timed, ...b.timed],
		spawned: {
			steps: [...a.spawned.steps, ...b.spawned.steps],
			finishes: [...a.spawned.finishes, ...b.spawned.finishes]
		}
	})
	const startWriteback = (
		root: g.Sha256,
		scope: g.Sha256,
		input: Parameters<(typeof writeback.kinds)[1]["start"]>[0]
	): Grown =>
		Arr.reduce(
			Arr.map(writeback.kinds[1].start(input), (spawn, ordinal): Grown =>
				pipe(startedStep(scope, ordinal), (key): Grown => ({
					rows: {
						...noRows,
						WritebackStartStep: [{ scope, ordinal: BigInt(ordinal), step: key, root }],
						WritebackDeliverInput: [{ step: key, root: root, attempt: spawn.input.attempt }]
					},
					...spawnedOf(
						{ step: key, kind: "Deliver", scope: scope },
						dueOf(writeback.kinds[0].due, spawn.input)
					)
				}))
			),
			nothingGrown,
			joined
		)
	const readWritebackDeliverInput = (root: g.Sha256, step: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.writebackReadWritebackDeliverInput
				.once({ params: { root, step }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ attempt: found.attempt }))
		})
	const readWritebackWritebackInput = (root: g.Sha256, scope: g.Sha256) =>
		Effect.gen(function* () {
			const row = yield* h.den.writebackReadWritebackWritebackInput
				.once({ params: { root, scope }, facts: {} })
				.pipe(settled, Effect.map(one))
			return Option.map(row, (found) => ({ attempt: found.attempt }))
		})
	const pauseChains: PauseChains<(typeof WritebackPausable)["handles"][number]> = {
		taken: refusedOf<Laws>(["WritebackPaused"]),
		turns: h.coordinator.writebackPauseTurns.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		live: h.coordinator.writebackPausedAll.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => ({ target: row.target, turn: row.turn })))
		),
		pause: (row) =>
			h.coordinator.writebackPause
				.once({ params: {}, facts: { insert: { WritebackPaused: [row] } } })
				.pipe(settled, Effect.asVoid),
		resume: (row) =>
			h.coordinator.writebackResume
				.once({ params: {}, facts: { insert: { WritebackResumed: [row] } } })
				.pipe(settled, Effect.asVoid)
	}
	const coordination: Ledger<never, typeof writebackRostered>["coordination"] = {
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
		Writeback: (key: string, input: Parameters<(typeof writeback.kinds)[1]["start"]>[0]) =>
			pipe(rootScope("Writeback", "Writeback", key), (scope) =>
				pipe(
					h.den.writebackRequestWriteback.once({
						params: {
							writebackWritebackScope: scope,
							writebackWritebackKey: key,
							writebackWritebackWritebackScope: [{ scope, root: scope }],
							writebackWritebackWritebackWritebackInput: [
								{ scope: scope, root: scope, attempt: input.attempt }
							],
							writebackWritebackWritebackRequestedWith: codecTextsOf([
								...pipe(
									[{ scope: scope, root: scope, attempt: input.attempt }],
									Arr.flatMap((row) => [
										Result.succeed("WritebackWritebackInput"),
										writebackWritebackInputTexts.attempt(row.attempt)
									])
								)
							]).pipe(
								Option.map((texts) => ({
									root: scope,
									fingerprint: writebackWritebackHeading,
									input: inputDigest("Writeback", "Writeback", texts)
								})),
								Option.toArray
							)
						},
						facts: {}
					}),
					settled,
					fresh,
					Effect.map((accepted) => ({ flow: writebackRostered, scope, fresh: accepted }))
				)
			)
	}
	const runners = {
		Deliver: runnerOf(
			writeback.kinds[0],
			{
				input: ({ root, step }) => readWritebackDeliverInput(root, step),
				read: () => Effect.succeed({}),
				commit: (done) =>
					Effect.gen(function* () {
						const grown = nothingGrown
						const outcome = yield* settled(
							h.commits.writebackCommitDeliver.once({
								params: { ...done.writes.params },
								facts: committedFacts(
									{
										insert: {
											WritebackResult: [
												{ step: done.turn.step, root: done.turn.root, outcome: "done" }
											],
											WritebackDone: [{ step: done.turn.step, root: done.turn.root }],
											WritebackHeld: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
											],
											WritebackDeliverOutput: [
												{ step: done.turn.step, root: done.turn.root, attempt: done.output.attempt }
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
		WritebackFinish: runnerOf(
			{
				name: "WritebackFinish",
				uses: writeback.kinds[1].finish.uses,
				retry: writeback.kinds[1].finish.retry,
				waits: writeback.kinds[1].finish.waits,
				awaits: [],
				body: (read: {
					readonly input: Parameters<(typeof writeback.kinds)[1]["start"]>[0]
					readonly endings: Parameters<(typeof writeback.kinds)[1]["finish"]["body"]>[1]
				}) => writeback.kinds[1].finish.body(read.input, read.endings)
			},
			{
				input: ({ root, step }) =>
					Effect.gen(function* () {
						const located = yield* h.den.writebackStepOf
							.once({ params: { root, step }, facts: {} })
							.pipe(settled, Effect.map(one))
						if (Option.isNone(located)) {
							return Option.none()
						}
						const scope = located.value.scope
						const input = yield* readWritebackWritebackInput(root, scope)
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
							h.commits.writebackCommitWritebackFinish.once({
								params: {},
								facts: {
									insert: {
										WritebackResult: [
											{ step: done.turn.step, root: done.turn.root, outcome: "done" }
										],
										WritebackDone: [{ step: done.turn.step, root: done.turn.root }],
										WritebackHeld: [
											{ step: done.turn.step, root: done.turn.root, attempt: done.turn.attempt }
										],
										WritebackWritebackFinishOutput: [{ step: done.turn.step, root: done.turn.root }]
									}
								}
							})
						)
						return { outcome, spawned: grown.spawned }
					}),
				fail: (failed) => Effect.die(failed.error)
			},
			Option.some("Writeback")
		)
	}
	const roots: { readonly [K in (typeof WritebackRootKind)["handles"][number]]: RootRunner } = {
		Writeback: {
			window: writeback.kinds[1].window,
			precondition: writeback.kinds[1].precondition,
			exclusive: writeback.kinds[1].exclusive,
			admit: (scope: g.Sha256) =>
				Effect.gen(function* () {
					const input = yield* readWritebackWritebackInput(scope, scope)
					if (Option.isNone(input)) {
						return Option.none()
					}
					const grown = startWriteback(scope, scope, input.value)
					const finish = finishStep(scope)
					const steps: Grown["steps"] = [
						...grown.steps,
						{ step: finish, kind: "WritebackFinish", scope, delay: atOnce }
					]
					const admitted: ReadonlyArray<g.Addition<typeof WritebackAdmitted>> = [
						...grown.rows.WritebackAdmitted,
						{ scope, root: scope }
					]
					const finishes: ReadonlyArray<g.Addition<typeof WritebackFinish>> = [
						...grown.rows.WritebackFinish,
						{ scope, step: finish, root: scope }
					]
					const outcome = yield* settled(
						h.den.writebackAdmit.once({
							params: { steps, root: scope },
							facts: {
								insert: {
									WritebackScope: grown.rows.WritebackScope,
									WritebackStartStep: grown.rows.WritebackStartStep,
									WritebackDeliverInput: grown.rows.WritebackDeliverInput,
									WritebackAdmitted: admitted,
									WritebackFinish: finishes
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
	const ledger: Ledger<FlowNeeds<typeof writeback>, typeof writebackRostered> = {
		flow: writebackRostered,
		lost: refusedOf<Laws>([
			"WritebackResult",
			"WritebackHeld",
			"WritebackRetry",
			"WritebackFenced",
			"WritebackAdmitted",
			"WritebackStep",
			"WritebackClaimOfStep",
			"WritebackClaimAfterEnd"
		]),
		seatTaken: () => false,
		now: h.den.writebackNow
			.once({ params: {}, facts: {} })
			.pipe(settled, Effect.flatMap(readingOf)),
		reading: (environment) =>
			h.den.writebackReading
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
							h.coordinator.writebackPromoteFirst.once({
								params: {
									environment: mintEnvironment(host.environment),
									deployment: mintDeployment(host.deployment)
								},
								facts: {}
							})
						),
					onSome: (after) =>
						settled(
							h.coordinator.writebackPromoteAfter.once({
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
		authenticated: h.commits.writebackAuthenticated
			.once({ params: {}, facts: {} })
			.pipe(settled, Effect.asVoid),
		holds: Effect.succeed([]),
		stepOf: (at) =>
			h.den.writebackStepOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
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
			h.den.writebackResultOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.outcome))
			),
		heldOf: (at) =>
			h.den.writebackHeldOf.once({ params: { root: at.root, step: at.step }, facts: {} }).pipe(
				settled,
				Effect.map((rows) => Option.map(one(rows), (row) => row.attempt))
			),
		claimsOf: (at) =>
			h.den.writebackClaimsOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		retriesOf: (at) =>
			h.den.writebackRetriesOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		fencedOf: (at) =>
			h.den.writebackFencedOf
				.once({ params: { root: at.root, step: at.step }, facts: {} })
				.pipe(settled, Effect.map(rowsOf)),
		scopeOf: ({ root, scope }) =>
			Effect.gen(function* () {
				if (!g.Sha256.equals(root, scope)) {
					return Option.none()
				}
				const standing = yield* h.den.writebackRootOf
					.once({ params: { root }, facts: {} })
					.pipe(settled, Effect.map(one))
				if (Option.isNone(standing)) {
					return Option.none()
				}
				const admitted = yield* h.den.writebackAdmittedOf
					.once({ params: { root, scope }, facts: {} })
					.pipe(settled, Effect.map(one))
				const skipped = yield* h.den.writebackSkippedOf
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
			h.den.writebackUnendedSteps.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		finished: ({ root, scope }) =>
			h.den.writebackFinished.once({ params: { root, scope }, facts: {} }).pipe(settled, any),
		busy: Effect.succeed([]),
		awaits: [],
		awaiting: () => Effect.succeed(false),
		ready: Effect.succeed([]),
		claim: (row) =>
			h.den.writebackClaim
				.once({
					params: { budget: row.budget },
					facts: {
						insert: {
							WritebackClaim: [{ step: row.step, root: row.root }],
							WritebackEnded: row.lapsed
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
				h.den.writebackRetry.once({
					params: {
						step: row.step,
						attempt: row.attempt,
						delay: row.delay,
						why: row.why,
						root: row.root
					},
					facts: {
						insert: { WritebackEnded: [{ step: row.step, root: row.root, attempt: row.attempt }] }
					}
				})
			),
		fence: (row) =>
			settled(
				h.den.writebackFence.once({
					params: {},
					facts: {
						insert: {
							WritebackEnded: [{ step: row.step, root: row.root, attempt: row.attempt }],
							WritebackFenced: [row]
						}
					}
				})
			),
		refuse: ({ step, root, attempt }, law) =>
			settled(
				h.den.writebackRefuse.once({
					params: {},
					facts: {
						insert: {
							WritebackResult: [{ step, root, outcome: "failed" }],
							WritebackFailed: [{ step, root }],
							WritebackHeld: [{ step, root, attempt }],
							WritebackRefusal: [{ step, root, law }]
						}
					}
				})
			),
		skip: (scope, by) =>
			settled(
				h.den.writebackSkip.once({
					params: {},
					facts: { insert: { WritebackSkipped: [{ scope, by, root: scope }] } }
				})
			),
		exhaust: ({ step, root, attempt }) =>
			settled(
				h.den.writebackExhaust.once({
					params: {},
					facts: {
						insert: {
							WritebackResult: [{ step, root, outcome: "failed" }],
							WritebackFailed: [{ step, root }],
							WritebackHeld: [{ step, root, attempt }],
							WritebackExhausted: [{ step, root }]
						}
					}
				})
			),
		queueHead: () => Effect.succeedNone,
		finishedRoots: h.den.writebackFinishedRoots.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.map((rows) => Arr.map(rowsOf(rows), (row) => row.scope))
		),
		retire: (root) => settled(h.retirer.writebackRetire.once({ params: { root }, facts: {} })),
		snapshot: h.den.writebackSnapshot.once({ params: {}, facts: {} }).pipe(
			settled,
			Effect.flatMap((rows) =>
				Effect.map(only(rows), (read): Snapshot<FlowNeeds<typeof writeback>> => {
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
				signals(h.den.writebackPending.watch({ params: {}, facts: {} })),
				signals(h.den.writebackRequested.watch({ params: {}, facts: {} })),
				signals(h.den.writebackRunning.watch({ params: {}, facts: {} })),
				signals(h.coordinator.writebackPausedAll.watch({ params: {}, facts: {} }))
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
