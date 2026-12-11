import { DenDelay, DenInstant, denInstantKey } from "@bjornpagen/den/lower/keys"
/** The programs den lowered the flow Writeback to, over its fragments, and its roles over the schema App; `den generate` writes them, and nothing edits them. */
import * as g from "@bjornpagen/grizzle"
import { App } from "#integration/slice/app.ts"
import { writeback as declaredFlow } from "#integration/slice/flows.ts"
import {
	WritebackKind,
	WritebackRootKind,
	WritebackOutcome,
	WritebackRetryWhy,
	WritebackPausable,
	WritebackScope,
	WritebackRoot,
	WritebackRequestedWith,
	WritebackAdmitted,
	WritebackSkipped,
	WritebackStep,
	WritebackStartStep,
	WritebackFinish,
	WritebackClaim,
	WritebackEnded,
	WritebackRetry,
	WritebackFenced,
	WritebackResult,
	WritebackDone,
	WritebackFailed,
	WritebackHeld,
	WritebackRefusal,
	WritebackExhausted,
	WritebackDeliverInput,
	WritebackWritebackInput,
	WritebackDeliverOutput,
	WritebackWritebackFinishOutput,
	WritebackPaused,
	WritebackResumed,
	WritebackServed,
	writebackGraph,
	writebackCoordination
} from "#integration/slice/generated/writeback.fragment.ts"
import { Loader } from "#integration/slice/roles.ts"

/** den's role for the flow Writeback: the database's instant, claims, retries, fenced attempts, failures, admissions, requests, and every read the scheduler makes. It holds the graph, the coordination group's chains and the steps and results of the flows its preconditions name, writing only the graph, so the scheduler's snapshot reads all of them in one statement. */
export const WritebackDen = g.role(
	App,
	"writeback_den",
	{ ...writebackGraph.relations, WritebackPaused, WritebackResumed, WritebackServed },
	{
		writes: {
			WritebackScope: "insert",
			WritebackRoot: "insert",
			WritebackRequestedWith: "insert",
			WritebackAdmitted: "insert",
			WritebackSkipped: "insert",
			WritebackStep: "insert",
			WritebackStartStep: "insert",
			WritebackFinish: "insert",
			WritebackClaim: "insert",
			WritebackEnded: "insert",
			WritebackRetry: "insert",
			WritebackFenced: "insert",
			WritebackResult: "insert",
			WritebackDone: "insert",
			WritebackFailed: "insert",
			WritebackHeld: "insert",
			WritebackRefusal: "insert",
			WritebackExhausted: "insert",
			WritebackDeliverInput: "insert",
			WritebackWritebackInput: "insert",
			WritebackWritebackFinishOutput: "insert"
		},
		contexts: [],
		scope: {}
	}
)

/** den's coordinator role for the flow Writeback: the turns of its exclusivity seats and pauses. It holds the coordination group's rosters and relations whole, no role holding a closed relation, and no live hold, which only den's role reads, over the graph it holds. */
export const WritebackCoordinator = g.role(
	App,
	"writeback_coordinator",
	{
		WritebackKind,
		WritebackRootKind,
		WritebackOutcome,
		WritebackRetryWhy,
		WritebackPausable,
		WritebackPaused,
		WritebackResumed,
		WritebackServed
	},
	{
		writes: { WritebackPaused: "insert", WritebackResumed: "insert", WritebackServed: "insert" },
		contexts: [],
		scope: {}
	}
)

const writebackPendingRead = g.query(WritebackDen).rule((r) => {
	const { root, step, kind, scope, due } = g.v(WritebackStep, "step")
	return r
		.match(WritebackStep, { root, step, kind, scope, due })
		.where(r.not(WritebackResult, { root, step }))
		.find({ root, step, kind, scope, due })
})

const writebackRequestedRead = g.query(WritebackDen).rule((r) => {
	const { scope } = g.v(WritebackScope, "scope")
	return r
		.match(WritebackRoot, { root: scope })
		.match(WritebackScope, { root: scope, scope })
		.where(
			r.not(WritebackAdmitted, { root: scope, scope }),
			r.not(WritebackSkipped, { root: scope, scope })
		)
		.find({ scope })
})

const writebackRunningRead = g.query(WritebackDen).rule((r) => {
	const { root, scope, step } = g.v(WritebackFinish, "finish")
	return r
		.match(WritebackFinish, { root, scope, step })
		.where(r.not(WritebackResult, { root, step }))
		.find({ scope })
})

const writebackLatestServed = g.query(writebackCoordination).rule((r) => {
	const { environment, at } = g.v(WritebackServed, "served")
	return r
		.match(WritebackServed, { environment, at })
		.where(g.Logic.eq(environment, g.param("environment", WritebackServed.fields.environment)))
		.find({ environment, at: r.max(at) })
})

export const writebackDenPrograms = Object.freeze({
	writebackNow: g.clocked(
		g.query(writebackGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	writebackReading: g.clocked(
		g.query(WritebackDen).reads({
			now: g.query(writebackGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
			serving: g.query(WritebackDen).rule((r) => {
				const { environment, at, deployment } = g.v(WritebackServed, "served")
				return r
					.match(
						writebackLatestServed.bind({
							environment: g.param("environment", WritebackServed.fields.environment)
						}),
						{ environment, at }
					)
					.match(WritebackServed, { environment, at, deployment })
					.find({ deployment, at })
			})
		}),
		{ "now.denNow": { unit: "millis", keys: [denInstantKey] } }
	),
	writebackClaim: g.clocked(
		g.ChangeSet.empty(writebackGraph)
			.insertAllComputed(
				{ WritebackClaim: [] },
				{
					until: g.Type.cast(
						g.Num.add(
							g.Type.base(g.param("denNow", DenInstant)),
							g.Type.base(g.param("budget", DenDelay))
						),
						DenInstant,
						denInstantKey
					)
				}
			)
			.insert(WritebackEnded, [])
			.read("held", (delta) =>
				g.query(writebackGraph).rule((r) => {
					const { step, root, attempt } = g.v(delta.added(WritebackClaim), "added")
					return r
						.match(delta.added(WritebackClaim), { step, root, attempt })
						.find({ step, root, attempt })
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	writebackRetry: g.clocked(
		g.ChangeSet.empty(writebackGraph)
			.insert(WritebackEnded, [])
			.insert(
				WritebackRetry,
				g.query(writebackGraph).rule((r) =>
					r.find({
						step: g.param("step", WritebackRetry.fields.step),
						attempt: g.param("attempt", WritebackRetry.fields.attempt),
						at: g.Type.cast(
							g.Num.add(
								g.Type.base(g.param("denNow", DenInstant)),
								g.Type.base(g.param("delay", DenDelay))
							),
							DenInstant,
							denInstantKey
						),
						why: g.param("why", WritebackRetry.fields.why),
						root: g.param("root", WritebackRetry.fields.root)
					})
				)
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	writebackFence: g.ChangeSet.empty(writebackGraph)
		.insert(WritebackEnded, [])
		.insert(WritebackFenced, []),
	writebackRefuse: g.ChangeSet.empty(writebackGraph)
		.insert(WritebackResult, [])
		.insert(WritebackFailed, [])
		.insert(WritebackHeld, [])
		.insert(WritebackRefusal, []),
	writebackExhaust: g.ChangeSet.empty(writebackGraph)
		.insert(WritebackResult, [])
		.insert(WritebackFailed, [])
		.insert(WritebackHeld, [])
		.insert(WritebackExhausted, []),
	writebackAdmit: g.clocked(
		g.ChangeSet.empty(writebackGraph)
			.insert(WritebackAdmitted, [])
			.insert(WritebackFinish, [])
			.insert(WritebackStartStep, [])
			.insert(WritebackScope, [])
			.insert(WritebackDeliverInput, [])
			.insert(
				WritebackStep,
				g.query(writebackGraph).rule((r) => {
					const steps = r.relation("steps", {
						step: WritebackStep.fields.step,
						kind: WritebackStep.fields.kind,
						scope: WritebackStep.fields.scope,
						delay: DenDelay
					})
					const { step, kind, scope, delay } = g.v(steps, "spawned")
					return r.match(steps, { step, kind, scope, delay }).find({
						step,
						kind,
						scope,
						due: g.Type.cast(
							g.Num.add(g.Type.base(g.param("denNow", DenInstant)), g.Type.base(delay)),
							DenInstant,
							denInstantKey
						),
						root: g.param("root", WritebackStep.fields.root)
					})
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	writebackSkip: g.ChangeSet.empty(writebackGraph).insert(WritebackSkipped, []),
	writebackSkippedOf: g.query(writebackGraph).rule((r) => {
		const { root, scope, by } = g.v(WritebackSkipped, "writebackSkipped")
		return r
			.match(WritebackSkipped, { root, scope, by })
			.where(
				g.Logic.eq(root, g.param("root", WritebackSkipped.fields.root)),
				g.Logic.eq(scope, g.param("scope", WritebackSkipped.fields.scope))
			)
			.find({ root, scope, by })
	}),
	writebackStepOf: g.query(writebackGraph).rule((r) => {
		const { root, step, kind, scope, due } = g.v(WritebackStep, "writebackStep")
		return r
			.match(WritebackStep, { root, step, kind, scope, due })
			.where(
				g.Logic.eq(root, g.param("root", WritebackStep.fields.root)),
				g.Logic.eq(step, g.param("step", WritebackStep.fields.step))
			)
			.find({ root, step, kind, scope, due })
	}),
	writebackResultOf: g.query(writebackGraph).rule((r) => {
		const { root, step, outcome } = g.v(WritebackResult, "writebackResult")
		return r
			.match(WritebackResult, { root, step, outcome })
			.where(
				g.Logic.eq(root, g.param("root", WritebackResult.fields.root)),
				g.Logic.eq(step, g.param("step", WritebackResult.fields.step))
			)
			.find({ root, step, outcome })
	}),
	writebackHeldOf: g.query(writebackGraph).rule((r) => {
		const { root, step, attempt } = g.v(WritebackHeld, "writebackHeld")
		return r
			.match(WritebackHeld, { root, step, attempt })
			.where(
				g.Logic.eq(root, g.param("root", WritebackHeld.fields.root)),
				g.Logic.eq(step, g.param("step", WritebackHeld.fields.step))
			)
			.find({ root, step, attempt })
	}),
	writebackAdmittedOf: g.query(writebackGraph).rule((r) => {
		const { root, scope } = g.v(WritebackAdmitted, "writebackAdmitted")
		return r
			.match(WritebackAdmitted, { root, scope })
			.where(
				g.Logic.eq(root, g.param("root", WritebackAdmitted.fields.root)),
				g.Logic.eq(scope, g.param("scope", WritebackAdmitted.fields.scope))
			)
			.find({ root, scope })
	}),
	writebackRootOf: g.query(writebackGraph).rule((r) => {
		const { kind, key, at } = g.v(WritebackRoot, "root")
		const { scope } = g.v(WritebackScope, "scope")
		return r
			.match(WritebackRoot, { root: scope, kind, key, at })
			.match(WritebackScope, { root: scope, scope })
			.where(g.Logic.eq(scope, g.param("root", WritebackRoot.fields.root)))
			.find({ scope, kind, key, at })
	}),
	writebackFinishedRoots: g
		.query(writebackGraph)
		.rule((r) => {
			const { scope, step } = g.v(WritebackFinish, "finish")
			return r
				.match(WritebackFinish, { root: scope, scope, step })
				.match(WritebackResult, { root: scope, step })
				.find({ scope })
		})
		.rule((r) => {
			const { scope } = g.v(WritebackSkipped, "skipped")
			return r.match(WritebackSkipped, { root: scope, scope }).find({ scope })
		}),
	writebackClaimsOf: g.query(writebackGraph).rule((r) => {
		const { root, step, attempt, until } = g.v(WritebackClaim, "claim")
		return r
			.match(WritebackClaim, { root, step, attempt, until })
			.where(
				g.Logic.eq(root, g.param("root", WritebackScope.fields.root)),
				g.Logic.eq(step, g.param("step", WritebackStep.fields.step))
			)
			.find({ step, attempt, until })
	}),
	writebackRetriesOf: g.query(writebackGraph).rule((r) => {
		const { root, step, attempt, at, why } = g.v(WritebackRetry, "retry")
		return r
			.match(WritebackRetry, { root, step, attempt, at, why })
			.where(
				g.Logic.eq(root, g.param("root", WritebackScope.fields.root)),
				g.Logic.eq(step, g.param("step", WritebackStep.fields.step))
			)
			.find({ step, attempt, at, why })
	}),
	writebackFencedOf: g.query(writebackGraph).rule((r) => {
		const { root, step, attempt } = g.v(WritebackFenced, "fenced")
		return r
			.match(WritebackFenced, { root, step, attempt })
			.where(
				g.Logic.eq(root, g.param("root", WritebackScope.fields.root)),
				g.Logic.eq(step, g.param("step", WritebackStep.fields.step))
			)
			.find({ step, attempt })
	}),
	writebackUnendedSteps: g.query(writebackGraph).rule((r) => {
		const { root, step, scope } = g.v(WritebackStep, "step")
		return r
			.match(WritebackStep, { root, step, scope })
			.where(
				g.Logic.eq(root, g.param("root", WritebackScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", WritebackScope.fields.scope)),
				r.not(WritebackResult, { root, step }),
				r.not(WritebackFinish, { root, scope, step })
			)
			.find({ step })
	}),
	writebackFinished: g.query(writebackGraph).rule((r) => {
		const { root, scope, step } = g.v(WritebackFinish, "finish")
		return r
			.match(WritebackFinish, { root, scope, step })
			.match(WritebackResult, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", WritebackScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", WritebackScope.fields.scope))
			)
			.find({ step })
	}),
	writebackPending: writebackPendingRead,
	writebackRequested: writebackRequestedRead,
	writebackRunning: writebackRunningRead,
	writebackSnapshot: g.query(WritebackDen).reads({
		steps: writebackPendingRead,
		claims: g.query(WritebackDen).rule((r) => {
			const { root, step, attempt, until } = g.v(WritebackClaim, "claim")
			return r
				.match(WritebackClaim, { root, step, attempt, until })
				.where(r.not(WritebackResult, { root, step }))
				.find({ step, attempt, until })
		}),
		retries: g.query(WritebackDen).rule((r) => {
			const { root, step, attempt, at, why } = g.v(WritebackRetry, "retry")
			return r
				.match(WritebackRetry, { root, step, attempt, at, why })
				.where(r.not(WritebackResult, { root, step }))
				.find({ step, attempt, at, why })
		}),
		fenced: g.query(WritebackDen).rule((r) => {
			const { root, step, attempt } = g.v(WritebackFenced, "fenced")
			return r
				.match(WritebackFenced, { root, step, attempt })
				.where(r.not(WritebackResult, { root, step }))
				.find({ step, attempt })
		}),
		requested: writebackRequestedRead,
		running: writebackRunningRead,
		roots: g.query(WritebackDen).rule((r) => {
			const { kind, key, at } = g.v(WritebackRoot, "root")
			const { scope } = g.v(WritebackScope, "scope")
			return r
				.match(WritebackRoot, { root: scope, kind, key, at })
				.match(WritebackScope, { root: scope, scope })
				.find({ scope, kind, key, at })
		}),
		paused: g.query(WritebackDen).rule((r) => {
			const { target, turn } = g.v(WritebackPaused, "writebackPaused")
			return r
				.match(WritebackPaused, { target, turn })
				.where(r.not(WritebackResumed, { target, turn }))
				.find({ target, turn })
		})
	}),
	writebackReadWritebackDeliverInput: g.query(writebackGraph).rule((r) => {
		const { root, step, attempt } = g.v(WritebackDeliverInput, "writebackDeliverInput")
		return r
			.match(WritebackDeliverInput, { root, step, attempt })
			.where(
				g.Logic.eq(root, g.param("root", WritebackDeliverInput.fields.root)),
				g.Logic.eq(step, g.param("step", WritebackDeliverInput.fields.step))
			)
			.find({ root, step, attempt })
	}),
	writebackReadWritebackWritebackInput: g.query(writebackGraph).rule((r) => {
		const { root, scope, attempt } = g.v(WritebackWritebackInput, "writebackWritebackInput")
		return r
			.match(WritebackWritebackInput, { root, scope, attempt })
			.where(
				g.Logic.eq(root, g.param("root", WritebackWritebackInput.fields.root)),
				g.Logic.eq(scope, g.param("scope", WritebackWritebackInput.fields.scope))
			)
			.find({ root, scope, attempt })
	}),
	writebackRequestWriteback: g.clocked(
		g.ChangeSet.empty(writebackGraph)
			.insert(
				WritebackScope,
				g.query(writebackGraph).rule((r) => {
					const requested = r.relation("writebackWritebackWritebackScope", {
						root: WritebackScope.fields.root,
						scope: WritebackScope.fields.scope
					})
					const { root, scope } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope })
						.where(r.not(WritebackRoot, { root }))
						.find({ root, scope })
				})
			)
			.insert(
				WritebackWritebackInput,
				g.query(writebackGraph).rule((r) => {
					const requested = r.relation("writebackWritebackWritebackWritebackInput", {
						root: WritebackWritebackInput.fields.root,
						scope: WritebackWritebackInput.fields.scope,
						attempt: WritebackWritebackInput.fields.attempt
					})
					const { root, scope, attempt } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope, attempt })
						.where(r.not(WritebackRoot, { root }))
						.find({ root, scope, attempt })
				})
			)
			.insert(
				WritebackRequestedWith,
				g
					.query(writebackGraph)
					.rule((r) => {
						const requested = r.relation("writebackWritebackWritebackRequestedWith", {
							root: WritebackRequestedWith.fields.root,
							fingerprint: WritebackRequestedWith.fields.fingerprint,
							input: WritebackRequestedWith.fields.input
						})
						const { root, fingerprint, input } = g.v(requested, "requested")
						return r
							.match(requested, { root, fingerprint, input })
							.where(r.not(WritebackRoot, { root }))
							.find({ root, fingerprint, input })
					})
					.rule((r) => {
						const requested = r.relation("writebackWritebackWritebackRequestedWith", {
							root: WritebackRequestedWith.fields.root,
							fingerprint: WritebackRequestedWith.fields.fingerprint,
							input: WritebackRequestedWith.fields.input
						})
						const { root, fingerprint, input } = g.v(requested, "requested")
						const { input: held } = g.v(WritebackRequestedWith, "held")
						return r
							.match(requested, { root, fingerprint, input })
							.match(WritebackRequestedWith, { root, fingerprint, input: held })
							.find({ root, fingerprint, input })
					})
			)
			.insert(
				WritebackRoot,
				g.query(writebackGraph).rule((r) => {
					const requested = r.relation("writebackWritebackWritebackScope", {
						root: WritebackScope.fields.root,
						scope: WritebackScope.fields.scope
					})
					const { root, scope } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope })
						.where(
							g.Logic.eq(scope, root),
							g.Logic.eq(root, g.param("writebackWritebackScope", WritebackRoot.fields.root)),
							r.not(WritebackRoot, { root })
						)
						.find({
							root,
							kind: WritebackRootKind.handle("Writeback"),
							key: g.param("writebackWritebackKey", WritebackRoot.fields.key),
							at: g.param("denNow", WritebackRoot.fields.at)
						})
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	)
})

export const writebackDenWorkload = g.workload(WritebackDen, writebackDenPrograms)

export const writebackCoordinatorPrograms = Object.freeze({
	writebackPromoteFirst: g.clocked(
		g.ChangeSet.empty(writebackCoordination).insert(
			WritebackServed,
			g.query(writebackCoordination).rule((r) =>
				r
					.where(
						r.not(WritebackServed, {
							environment: g.param("environment", WritebackServed.fields.environment)
						})
					)
					.find({
						environment: g.param("environment", WritebackServed.fields.environment),
						at: g.param("denNow", WritebackServed.fields.at),
						deployment: g.param("deployment", WritebackServed.fields.deployment)
					})
			)
		),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	writebackPromoteAfter: g.clocked(
		g.ChangeSet.empty(writebackCoordination).insert(
			WritebackServed,
			g.query(writebackCoordination).rule((r) => {
				const { environment, at: latest } = g.v(WritebackServed, "served")
				return r
					.match(
						writebackLatestServed.bind({
							environment: g.param("environment", WritebackServed.fields.environment)
						}),
						{ environment, at: latest }
					)
					.where(g.Logic.eq(latest, g.param("after", WritebackServed.fields.at)))
					.find({
						environment,
						at: g.param("denNow", WritebackServed.fields.at),
						deployment: g.param("deployment", WritebackServed.fields.deployment)
					})
			})
		),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	writebackPause: g.ChangeSet.empty(writebackCoordination).insert(WritebackPaused, []),
	writebackResume: g.ChangeSet.empty(writebackCoordination).insert(WritebackResumed, []),
	writebackPauseTurns: g.query(writebackCoordination).rule((r) => {
		const { target, turn } = g.v(WritebackPaused, "writebackPaused")
		return r.match(WritebackPaused, { target, turn }).find({ target, turn: r.max(turn) })
	}),
	writebackPausedAll: g.query(writebackCoordination).rule((r) => {
		const { target, turn } = g.v(WritebackPaused, "writebackPaused")
		return r
			.match(WritebackPaused, { target, turn })
			.where(r.not(WritebackResumed, { target, turn }))
			.find({ target, turn })
	})
})

export const writebackCoordinatorWorkload = g.workload(
	WritebackCoordinator,
	writebackCoordinatorPrograms
)

/** den's retiring role for the flow Writeback: it clears finished roots' graphs, deleting every row of a root's graph but its record, under its root, and writes nothing else. */
export const WritebackRetirer = g.role(
	App,
	"writeback_retirer",
	{ ...writebackGraph.relations },
	{
		writes: {
			WritebackScope: "write",
			WritebackAdmitted: "write",
			WritebackSkipped: "write",
			WritebackStep: "write",
			WritebackStartStep: "write",
			WritebackFinish: "write",
			WritebackClaim: "write",
			WritebackEnded: "write",
			WritebackRetry: "write",
			WritebackFenced: "write",
			WritebackResult: "write",
			WritebackDone: "write",
			WritebackFailed: "write",
			WritebackHeld: "write",
			WritebackRefusal: "write",
			WritebackExhausted: "write",
			WritebackDeliverInput: "write",
			WritebackWritebackInput: "write",
			WritebackDeliverOutput: "write",
			WritebackWritebackFinishOutput: "write"
		},
		contexts: [],
		scope: {}
	}
)

export const writebackRetirerPrograms = Object.freeze({
	writebackRetire: g.ChangeSet.empty(writebackGraph).deleteWhere({
		WritebackScope: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackAdmitted: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackSkipped: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackStep: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackStartStep: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackFinish: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackClaim: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackEnded: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackRetry: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackFenced: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackResult: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackDone: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackFailed: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackHeld: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackRefusal: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackExhausted: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackDeliverInput: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackWritebackInput: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackDeliverOutput: { root: g.param("root", WritebackRoot.fields.root) },
		WritebackWritebackFinishOutput: { root: g.param("root", WritebackRoot.fields.root) }
	})
})

export const writebackRetirerWorkload = g.workload(WritebackRetirer, writebackRetirerPrograms)

/** The commits and declared reads of the flow Writeback, over its app role Loader, and a read of the database's instant that says the role's login is let in. */
export const writebackCommitPrograms = Object.freeze({
	writebackAuthenticated: g.clocked(
		g.query(writebackGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	writebackCommitDeliver: g.ChangeSet.union(
		g.ChangeSet.empty(writebackGraph)
			.insert(WritebackResult, [])
			.insert(WritebackDone, [])
			.insert(WritebackHeld, [])
			.insert(WritebackDeliverOutput, []),
		declaredFlow.kinds[0].writes.changes(Loader)
	),
	writebackCommitWritebackFinish: g.ChangeSet.empty(writebackGraph)
		.insert(WritebackResult, [])
		.insert(WritebackDone, [])
		.insert(WritebackHeld, [])
		.insert(WritebackWritebackFinishOutput, [])
})

export const writebackCommits = g.workload(Loader, writebackCommitPrograms)
