import { DenDelay, DenInstant, denInstantKey } from "@bjornpagen/den/lower/keys"
/** The programs den lowered the flow Fan to, over its fragments, and its roles over the schema App; `den generate` writes them, and nothing edits them. */
import * as g from "@bjornpagen/grizzle"
import { Array as Arr } from "effect"
import { App } from "#integration/slice/app.ts"
import { fan as declaredFlow } from "#integration/slice/flows.ts"
import {
	FanKind,
	FanRootKind,
	FanChildKind,
	FanOutcome,
	FanRetryWhy,
	FanPausable,
	FanResource,
	FanScope,
	FanRoot,
	FanRequestedWith,
	FanWithin,
	FanExclusiveKey,
	FanAdmitted,
	FanSkipped,
	FanStep,
	FanStartStep,
	FanStartScope,
	FanFinish,
	FanClaim,
	FanEnded,
	FanRetry,
	FanFenced,
	FanResult,
	FanDone,
	FanFailed,
	FanHeld,
	FanRefusal,
	FanExhausted,
	FanSquareInput,
	FanDustInput,
	FanMopInput,
	FanBatchInput,
	FanFanRunInput,
	FanSweepInput,
	FanWantedInput,
	FanWantedKey,
	FanSquareOutput,
	FanDustOutput,
	FanMopOutput,
	FanBatchFinishOutput,
	FanFanRunFinishOutput,
	FanSweepFinishOutput,
	FanWantedFinishOutput,
	FanSquareReadWeights,
	FanExclusive,
	FanReleased,
	FanPaused,
	FanResumed,
	FanServed,
	FanSquareReadWeightsRecords,
	fanGraph,
	fanCoordination
} from "#integration/slice/generated/fan.fragment.ts"
import { Loader } from "#integration/slice/roles.ts"

/** den's role for the flow Fan: the database's instant, claims, retries, fenced attempts, failures, admissions, requests, and every read the scheduler makes. It holds the graph, the coordination group's chains, live holds and the steps and results of the flows its preconditions name, writing only the graph, so the scheduler's snapshot reads all of them in one statement. */
export const FanDen = g.role(
	App,
	"fan_den",
	{
		...fanGraph.relations,
		FanExclusive,
		FanReleased,
		FanPaused,
		FanResumed,
		FanServed,
		FanLive: g.query(App).rule((r) => {
			const { resource, seat, step, root, attempt, until } = g.v(App.relations.FanLive, "live")
			return r
				.match(App.relations.FanLive, { resource, seat, step, root, attempt, until })
				.find({ resource, seat, step, root, attempt, until })
		})
	},
	{
		writes: {
			FanScope: "insert",
			FanRoot: "insert",
			FanRequestedWith: "insert",
			FanWithin: "insert",
			FanExclusiveKey: "insert",
			FanAdmitted: "insert",
			FanSkipped: "insert",
			FanStep: "insert",
			FanStartStep: "insert",
			FanStartScope: "insert",
			FanFinish: "insert",
			FanClaim: "insert",
			FanEnded: "insert",
			FanRetry: "insert",
			FanFenced: "insert",
			FanResult: "insert",
			FanDone: "insert",
			FanFailed: "insert",
			FanHeld: "insert",
			FanRefusal: "insert",
			FanExhausted: "insert",
			FanSquareInput: "insert",
			FanDustInput: "insert",
			FanMopInput: "insert",
			FanBatchInput: "insert",
			FanFanRunInput: "insert",
			FanSweepInput: "insert",
			FanWantedInput: "insert",
			FanWantedKey: "insert",
			FanBatchFinishOutput: "insert",
			FanFanRunFinishOutput: "insert",
			FanSweepFinishOutput: "insert",
			FanWantedFinishOutput: "insert",
			FanSquareReadWeights: "insert",
			FanHold: "insert",
			...g.writesUnder(
				"insert",
				Arr.map(FanSquareReadWeightsRecords.relations, (rel) => rel.name)
			)
		},
		contexts: [],
		scope: {}
	}
)

/** den's coordinator role for the flow Fan: the turns of its exclusivity seats and pauses. It holds the coordination group's rosters and relations whole, no role holding a closed relation, and no live hold, which only den's role reads, over the graph it holds. */
export const FanCoordinator = g.role(
	App,
	"fan_coordinator",
	{
		FanKind,
		FanRootKind,
		FanChildKind,
		FanOutcome,
		FanRetryWhy,
		FanPausable,
		FanResource,
		FanExclusive,
		FanReleased,
		FanPaused,
		FanResumed,
		FanServed
	},
	{
		writes: {
			FanExclusive: "insert",
			FanReleased: "insert",
			FanPaused: "insert",
			FanResumed: "insert",
			FanServed: "insert"
		},
		contexts: [],
		scope: {}
	}
)

const fanPendingRead = g.query(FanDen).rule((r) => {
	const { root, step, kind, scope, due } = g.v(FanStep, "step")
	return r
		.match(FanStep, { root, step, kind, scope, due })
		.where(r.not(FanResult, { root, step }))
		.find({ root, step, kind, scope, due })
})

const fanRequestedRead = g.query(FanDen).rule((r) => {
	const { scope } = g.v(FanScope, "scope")
	return r
		.match(FanRoot, { root: scope })
		.match(FanScope, { root: scope, scope })
		.where(r.not(FanAdmitted, { root: scope, scope }), r.not(FanSkipped, { root: scope, scope }))
		.find({ scope })
})

const fanRunningRead = g.query(FanDen).rule((r) => {
	const { root, scope, step } = g.v(FanFinish, "finish")
	return r
		.match(FanFinish, { root, scope, step })
		.where(r.not(FanResult, { root, step }))
		.find({ scope })
})

const fanLatestServed = g.query(fanCoordination).rule((r) => {
	const { environment, at } = g.v(FanServed, "served")
	return r
		.match(FanServed, { environment, at })
		.where(g.Logic.eq(environment, g.param("environment", FanServed.fields.environment)))
		.find({ environment, at: r.max(at) })
})

export const fanDenPrograms = Object.freeze({
	fanNow: g.clocked(
		g.query(fanGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanReading: g.clocked(
		g.query(FanDen).reads({
			now: g.query(fanGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
			serving: g.query(FanDen).rule((r) => {
				const { environment, at, deployment } = g.v(FanServed, "served")
				return r
					.match(
						fanLatestServed.bind({
							environment: g.param("environment", FanServed.fields.environment)
						}),
						{ environment, at }
					)
					.match(FanServed, { environment, at, deployment })
					.find({ deployment, at })
			})
		}),
		{ "now.denNow": { unit: "millis", keys: [denInstantKey] } }
	),
	fanClaim: g.clocked(
		g.ChangeSet.empty(fanGraph)
			.insertAllComputed(
				{ FanClaim: [] },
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
			.insert(FanEnded, [])
			.read("held", (delta) =>
				g.query(fanGraph).rule((r) => {
					const { step, root, attempt } = g.v(delta.added(FanClaim), "added")
					return r
						.match(delta.added(FanClaim), { step, root, attempt })
						.find({ step, root, attempt })
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanRetry: g.clocked(
		g.ChangeSet.empty(fanGraph)
			.insert(FanEnded, [])
			.insert(
				FanRetry,
				g.query(fanGraph).rule((r) =>
					r.find({
						step: g.param("step", FanRetry.fields.step),
						attempt: g.param("attempt", FanRetry.fields.attempt),
						at: g.Type.cast(
							g.Num.add(
								g.Type.base(g.param("denNow", DenInstant)),
								g.Type.base(g.param("delay", DenDelay))
							),
							DenInstant,
							denInstantKey
						),
						why: g.param("why", FanRetry.fields.why),
						root: g.param("root", FanRetry.fields.root)
					})
				)
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanFence: g.ChangeSet.empty(fanGraph).insert(FanEnded, []).insert(FanFenced, []),
	fanHolds: g.query(FanDen).rule((r) => {
		const { resource, seat, step, root, attempt, until } = g.v(FanDen.relations.FanLive, "live")
		return r
			.match(FanDen.relations.FanLive, { resource, seat, step, root, attempt, until })
			.find({ resource, seat, step, root, attempt, until })
	}),
	fanRefuse: g.ChangeSet.empty(fanGraph)
		.insert(FanResult, [])
		.insert(FanFailed, [])
		.insert(FanHeld, [])
		.insert(FanRefusal, []),
	fanExhaust: g.ChangeSet.empty(fanGraph)
		.insert(FanResult, [])
		.insert(FanFailed, [])
		.insert(FanHeld, [])
		.insert(FanExhausted, []),
	fanAdmit: g.clocked(
		g.ChangeSet.empty(fanGraph)
			.insert(FanAdmitted, [])
			.insert(FanFinish, [])
			.insert(FanStartStep, [])
			.insert(FanScope, [])
			.insert(FanWithin, [])
			.insert(FanStartScope, [])
			.insert(FanSquareInput, [])
			.insert(FanDustInput, [])
			.insert(FanMopInput, [])
			.insert(FanBatchInput, [])
			.insert(
				FanStep,
				g.query(fanGraph).rule((r) => {
					const steps = r.relation("steps", {
						step: FanStep.fields.step,
						kind: FanStep.fields.kind,
						scope: FanStep.fields.scope,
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
						root: g.param("root", FanStep.fields.root)
					})
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanSkip: g.ChangeSet.empty(fanGraph).insert(FanSkipped, []),
	fanSkippedOf: g.query(fanGraph).rule((r) => {
		const { root, scope, by } = g.v(FanSkipped, "fanSkipped")
		return r
			.match(FanSkipped, { root, scope, by })
			.where(
				g.Logic.eq(root, g.param("root", FanSkipped.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanSkipped.fields.scope))
			)
			.find({ root, scope, by })
	}),
	fanStepOf: g.query(fanGraph).rule((r) => {
		const { root, step, kind, scope, due } = g.v(FanStep, "fanStep")
		return r
			.match(FanStep, { root, step, kind, scope, due })
			.where(
				g.Logic.eq(root, g.param("root", FanStep.fields.root)),
				g.Logic.eq(step, g.param("step", FanStep.fields.step))
			)
			.find({ root, step, kind, scope, due })
	}),
	fanResultOf: g.query(fanGraph).rule((r) => {
		const { root, step, outcome } = g.v(FanResult, "fanResult")
		return r
			.match(FanResult, { root, step, outcome })
			.where(
				g.Logic.eq(root, g.param("root", FanResult.fields.root)),
				g.Logic.eq(step, g.param("step", FanResult.fields.step))
			)
			.find({ root, step, outcome })
	}),
	fanHeldOf: g.query(fanGraph).rule((r) => {
		const { root, step, attempt } = g.v(FanHeld, "fanHeld")
		return r
			.match(FanHeld, { root, step, attempt })
			.where(
				g.Logic.eq(root, g.param("root", FanHeld.fields.root)),
				g.Logic.eq(step, g.param("step", FanHeld.fields.step))
			)
			.find({ root, step, attempt })
	}),
	fanWithinOf: g.query(fanGraph).rule((r) => {
		const { root, scope, parent, kind } = g.v(FanWithin, "fanWithin")
		return r
			.match(FanWithin, { root, scope, parent, kind })
			.where(
				g.Logic.eq(root, g.param("root", FanWithin.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanWithin.fields.scope))
			)
			.find({ root, scope, parent, kind })
	}),
	fanAdmittedOf: g.query(fanGraph).rule((r) => {
		const { root, scope } = g.v(FanAdmitted, "fanAdmitted")
		return r
			.match(FanAdmitted, { root, scope })
			.where(
				g.Logic.eq(root, g.param("root", FanAdmitted.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanAdmitted.fields.scope))
			)
			.find({ root, scope })
	}),
	fanRootOf: g.query(fanGraph).rule((r) => {
		const { kind, key, at } = g.v(FanRoot, "root")
		const { scope } = g.v(FanScope, "scope")
		return r
			.match(FanRoot, { root: scope, kind, key, at })
			.match(FanScope, { root: scope, scope })
			.where(g.Logic.eq(scope, g.param("root", FanRoot.fields.root)))
			.find({ scope, kind, key, at })
	}),
	fanExclusiveKeyOf: g.query(fanGraph).rule((r) => {
		const { root, scope, key, id, at } = g.v(FanExclusiveKey, "fanExclusiveKey")
		return r
			.match(FanExclusiveKey, { root, scope, key, id, at })
			.where(
				g.Logic.eq(root, g.param("root", FanExclusiveKey.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanExclusiveKey.fields.scope))
			)
			.find({ root, scope, key, id, at })
	}),
	fanQueueHead: g
		.query(fanGraph)
		.rule((r) => {
			const { root, scope, key, id, at } = g.v(FanExclusiveKey, "fanExclusiveKey")
			return r
				.match(FanExclusiveKey, { root, scope, key, id, at })
				.where(
					g.Logic.eq(scope, root),
					g.Logic.eq(id, g.param("id", FanExclusiveKey.fields.id)),
					g.Logic.ge(at, g.param("from", FanExclusiveKey.fields.at)),
					r.not(FanAdmitted, { root, scope: root }),
					r.not(FanSkipped, { root, scope: root })
				)
				.find({ root, at })
		})
		.orderBy(["at", "asc"], ["root", "asc"])
		.take(1),
	fanFinishedRoots: g
		.query(fanGraph)
		.rule((r) => {
			const { scope, step } = g.v(FanFinish, "finish")
			return r
				.match(FanFinish, { root: scope, scope, step })
				.match(FanResult, { root: scope, step })
				.find({ scope })
		})
		.rule((r) => {
			const { scope } = g.v(FanSkipped, "skipped")
			return r.match(FanSkipped, { root: scope, scope }).find({ scope })
		}),
	fanClaimsOf: g.query(fanGraph).rule((r) => {
		const { root, step, attempt, until } = g.v(FanClaim, "claim")
		return r
			.match(FanClaim, { root, step, attempt, until })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(step, g.param("step", FanStep.fields.step))
			)
			.find({ step, attempt, until })
	}),
	fanRetriesOf: g.query(fanGraph).rule((r) => {
		const { root, step, attempt, at, why } = g.v(FanRetry, "retry")
		return r
			.match(FanRetry, { root, step, attempt, at, why })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(step, g.param("step", FanStep.fields.step))
			)
			.find({ step, attempt, at, why })
	}),
	fanFencedOf: g.query(fanGraph).rule((r) => {
		const { root, step, attempt } = g.v(FanFenced, "fenced")
		return r
			.match(FanFenced, { root, step, attempt })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(step, g.param("step", FanStep.fields.step))
			)
			.find({ step, attempt })
	}),
	fanUnendedSteps: g.query(fanGraph).rule((r) => {
		const { root, step, scope } = g.v(FanStep, "step")
		return r
			.match(FanStep, { root, step, scope })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanScope.fields.scope)),
				r.not(FanResult, { root, step }),
				r.not(FanFinish, { root, scope, step })
			)
			.find({ step })
	}),
	fanOpenChildren: g.query(fanGraph).rule((r) => {
		const { root, scope, parent } = g.v(FanWithin, "within")
		const { step } = g.v(FanFinish, "finish")
		return r
			.match(FanWithin, { root, scope, parent })
			.match(FanFinish, { root, scope, step })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(parent, g.param("scope", FanScope.fields.scope)),
				r.not(FanResult, { root, step })
			)
			.find({ child: scope })
	}),
	fanFinished: g.query(fanGraph).rule((r) => {
		const { root, scope, step } = g.v(FanFinish, "finish")
		return r
			.match(FanFinish, { root, scope, step })
			.match(FanResult, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanScope.fields.scope))
			)
			.find({ step })
	}),
	fanPending: fanPendingRead,
	fanRequested: fanRequestedRead,
	fanRunning: fanRunningRead,
	fanSnapshot: g.query(FanDen).reads({
		steps: fanPendingRead,
		claims: g.query(FanDen).rule((r) => {
			const { root, step, attempt, until } = g.v(FanClaim, "claim")
			return r
				.match(FanClaim, { root, step, attempt, until })
				.where(r.not(FanResult, { root, step }))
				.find({ step, attempt, until })
		}),
		retries: g.query(FanDen).rule((r) => {
			const { root, step, attempt, at, why } = g.v(FanRetry, "retry")
			return r
				.match(FanRetry, { root, step, attempt, at, why })
				.where(r.not(FanResult, { root, step }))
				.find({ step, attempt, at, why })
		}),
		fenced: g.query(FanDen).rule((r) => {
			const { root, step, attempt } = g.v(FanFenced, "fenced")
			return r
				.match(FanFenced, { root, step, attempt })
				.where(r.not(FanResult, { root, step }))
				.find({ step, attempt })
		}),
		requested: fanRequestedRead,
		running: fanRunningRead,
		withins: g.query(FanDen).rule((r) => {
			const { scope, parent, kind } = g.v(FanWithin, "fanWithin")
			return r.match(FanWithin, { scope, parent, kind }).find({ scope, parent, kind })
		}),
		roots: g.query(FanDen).rule((r) => {
			const { kind, key, at } = g.v(FanRoot, "root")
			const { scope } = g.v(FanScope, "scope")
			return r
				.match(FanRoot, { root: scope, kind, key, at })
				.match(FanScope, { root: scope, scope })
				.find({ scope, kind, key, at })
		}),
		keys: g.query(FanDen).rule((r) => {
			const { scope, key, id } = g.v(FanExclusiveKey, "fanExclusiveKey")
			return r.match(FanExclusiveKey, { scope, key, id }).find({ scope, key, id })
		}),
		holds: g.query(FanDen).rule((r) => {
			const { resource, seat, step, root, attempt, until } = g.v(FanDen.relations.FanLive, "live")
			return r
				.match(FanDen.relations.FanLive, { resource, seat, step, root, attempt, until })
				.find({ resource, seat, step, root, attempt, until })
		}),
		exclusives: g.query(FanDen).rule((r) => {
			const { kind, key, turn, scope, at } = g.v(FanExclusive, "fanExclusive")
			return r
				.match(FanExclusive, { kind, key, turn, scope, at })
				.where(r.not(FanReleased, { kind, key, turn }))
				.find({ kind, key, turn, scope, at })
		}),
		paused: g.query(FanDen).rule((r) => {
			const { target, turn } = g.v(FanPaused, "fanPaused")
			return r
				.match(FanPaused, { target, turn })
				.where(r.not(FanResumed, { target, turn }))
				.find({ target, turn })
		})
	}),
	fanReadFanSquareInput: g.query(fanGraph).rule((r) => {
		const { root, step, batch, n } = g.v(FanSquareInput, "fanSquareInput")
		return r
			.match(FanSquareInput, { root, step, batch, n })
			.where(
				g.Logic.eq(root, g.param("root", FanSquareInput.fields.root)),
				g.Logic.eq(step, g.param("step", FanSquareInput.fields.step))
			)
			.find({ root, step, batch, n })
	}),
	fanReadFanDustInput: g.query(fanGraph).rule((r) => {
		const { root, step, sweep } = g.v(FanDustInput, "fanDustInput")
		return r
			.match(FanDustInput, { root, step, sweep })
			.where(
				g.Logic.eq(root, g.param("root", FanDustInput.fields.root)),
				g.Logic.eq(step, g.param("step", FanDustInput.fields.step))
			)
			.find({ root, step, sweep })
	}),
	fanReadFanMopInput: g.query(fanGraph).rule((r) => {
		const { root, step, sweep } = g.v(FanMopInput, "fanMopInput")
		return r
			.match(FanMopInput, { root, step, sweep })
			.where(
				g.Logic.eq(root, g.param("root", FanMopInput.fields.root)),
				g.Logic.eq(step, g.param("step", FanMopInput.fields.step))
			)
			.find({ root, step, sweep })
	}),
	fanReadFanBatchInput: g.query(fanGraph).rule((r) => {
		const { root, scope, batch, size } = g.v(FanBatchInput, "fanBatchInput")
		return r
			.match(FanBatchInput, { root, scope, batch, size })
			.where(
				g.Logic.eq(root, g.param("root", FanBatchInput.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanBatchInput.fields.scope))
			)
			.find({ root, scope, batch, size })
	}),
	fanOutputsBatchSquare: g.query(fanGraph).rule((r) => {
		const { root, step, scope } = g.v(FanStep, "step")
		const { square } = g.v(FanSquareOutput, "output")
		return r
			.match(FanStep, { root, step, kind: "Square", scope })
			.match(FanSquareOutput, { root, step, square })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanScope.fields.scope))
			)
			.find({ step, square })
	}),
	fanInputsBatchSquare: g.query(fanGraph).rule((r) => {
		const { root, step, scope } = g.v(FanStep, "step")
		const { batch, n } = g.v(FanSquareInput, "input")
		return r
			.match(FanStep, { root, step, kind: "Square", scope })
			.match(FanSquareInput, { root, step, batch, n })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanScope.fields.scope))
			)
			.find({ step, batch, n })
	}),
	fanFailuresBatchSquare: g.query(fanGraph).rule((r) => {
		const { root, step, scope } = g.v(FanStep, "step")
		return r
			.match(FanStep, { root, step, kind: "Square", scope })
			.match(FanResult, { root, step, outcome: "failed" })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanScope.fields.scope))
			)
			.find({ step })
	}),
	fanReadFanFanRunInput: g.query(fanGraph).rule((r) => {
		const { root, scope, batch, size } = g.v(FanFanRunInput, "fanFanRunInput")
		return r
			.match(FanFanRunInput, { root, scope, batch, size })
			.where(
				g.Logic.eq(root, g.param("root", FanFanRunInput.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanFanRunInput.fields.scope))
			)
			.find({ root, scope, batch, size })
	}),
	fanRequestFanRun: g.clocked(
		g.ChangeSet.empty(fanGraph)
			.insert(
				FanScope,
				g.query(fanGraph).rule((r) => {
					const requested = r.relation("fanFanRunFanScope", {
						root: FanScope.fields.root,
						scope: FanScope.fields.scope
					})
					const { root, scope } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope })
						.where(r.not(FanRoot, { root }))
						.find({ root, scope })
				})
			)
			.insert(
				FanFanRunInput,
				g.query(fanGraph).rule((r) => {
					const requested = r.relation("fanFanRunFanFanRunInput", {
						root: FanFanRunInput.fields.root,
						scope: FanFanRunInput.fields.scope,
						batch: FanFanRunInput.fields.batch,
						size: FanFanRunInput.fields.size
					})
					const { root, scope, batch, size } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope, batch, size })
						.where(r.not(FanRoot, { root }))
						.find({ root, scope, batch, size })
				})
			)
			.insert(
				FanRequestedWith,
				g
					.query(fanGraph)
					.rule((r) => {
						const requested = r.relation("fanFanRunFanRequestedWith", {
							root: FanRequestedWith.fields.root,
							fingerprint: FanRequestedWith.fields.fingerprint,
							input: FanRequestedWith.fields.input
						})
						const { root, fingerprint, input } = g.v(requested, "requested")
						return r
							.match(requested, { root, fingerprint, input })
							.where(r.not(FanRoot, { root }))
							.find({ root, fingerprint, input })
					})
					.rule((r) => {
						const requested = r.relation("fanFanRunFanRequestedWith", {
							root: FanRequestedWith.fields.root,
							fingerprint: FanRequestedWith.fields.fingerprint,
							input: FanRequestedWith.fields.input
						})
						const { root, fingerprint, input } = g.v(requested, "requested")
						const { input: held } = g.v(FanRequestedWith, "held")
						return r
							.match(requested, { root, fingerprint, input })
							.match(FanRequestedWith, { root, fingerprint, input: held })
							.find({ root, fingerprint, input })
					})
			)
			.insert(
				FanRoot,
				g.query(fanGraph).rule((r) => {
					const requested = r.relation("fanFanRunFanScope", {
						root: FanScope.fields.root,
						scope: FanScope.fields.scope
					})
					const { root, scope } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope })
						.where(
							g.Logic.eq(scope, root),
							g.Logic.eq(root, g.param("fanFanRunScope", FanRoot.fields.root)),
							r.not(FanRoot, { root })
						)
						.find({
							root,
							kind: FanRootKind.handle("FanRun"),
							key: g.param("fanFanRunKey", FanRoot.fields.key),
							at: g.param("denNow", FanRoot.fields.at)
						})
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanOutputsFanRunBatch: g.query(fanGraph).rule((r) => {
		const { root, scope, parent } = g.v(FanWithin, "within")
		const { step } = g.v(FanFinish, "finish")
		return r
			.match(FanWithin, { root, scope, parent, kind: "Batch" })
			.match(FanFinish, { root, scope, step })
			.match(FanBatchFinishOutput, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(parent, g.param("scope", FanScope.fields.scope))
			)
			.find({ step })
	}),
	fanInputsFanRunBatch: g.query(fanGraph).rule((r) => {
		const { root, scope, parent } = g.v(FanWithin, "within")
		const { step } = g.v(FanFinish, "finish")
		const { batch, size } = g.v(FanBatchInput, "input")
		return r
			.match(FanWithin, { root, scope, parent, kind: "Batch" })
			.match(FanFinish, { root, scope, step })
			.match(FanBatchInput, { root, scope, batch, size })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(parent, g.param("scope", FanScope.fields.scope))
			)
			.find({ step, batch, size })
	}),
	fanFailuresFanRunBatch: g.query(fanGraph).rule((r) => {
		const { root, scope, parent } = g.v(FanWithin, "within")
		const { step } = g.v(FanFinish, "finish")
		return r
			.match(FanWithin, { root, scope, parent, kind: "Batch" })
			.match(FanFinish, { root, scope, step })
			.match(FanResult, { root, step, outcome: "failed" })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(parent, g.param("scope", FanScope.fields.scope))
			)
			.find({ step })
	}),
	fanReadFanSweepInput: g.query(fanGraph).rule((r) => {
		const { root, scope, sweep } = g.v(FanSweepInput, "fanSweepInput")
		return r
			.match(FanSweepInput, { root, scope, sweep })
			.where(
				g.Logic.eq(root, g.param("root", FanSweepInput.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanSweepInput.fields.scope))
			)
			.find({ root, scope, sweep })
	}),
	fanRequestSweep: g.clocked(
		g.ChangeSet.empty(fanGraph)
			.insert(
				FanScope,
				g.query(fanGraph).rule((r) => {
					const requested = r.relation("fanSweepFanScope", {
						root: FanScope.fields.root,
						scope: FanScope.fields.scope
					})
					const { root, scope } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope })
						.where(r.not(FanRoot, { root }))
						.find({ root, scope })
				})
			)
			.insert(
				FanSweepInput,
				g.query(fanGraph).rule((r) => {
					const requested = r.relation("fanSweepFanSweepInput", {
						root: FanSweepInput.fields.root,
						scope: FanSweepInput.fields.scope,
						sweep: FanSweepInput.fields.sweep
					})
					const { root, scope, sweep } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope, sweep })
						.where(r.not(FanRoot, { root }))
						.find({ root, scope, sweep })
				})
			)
			.insert(
				FanRequestedWith,
				g
					.query(fanGraph)
					.rule((r) => {
						const requested = r.relation("fanSweepFanRequestedWith", {
							root: FanRequestedWith.fields.root,
							fingerprint: FanRequestedWith.fields.fingerprint,
							input: FanRequestedWith.fields.input
						})
						const { root, fingerprint, input } = g.v(requested, "requested")
						return r
							.match(requested, { root, fingerprint, input })
							.where(r.not(FanRoot, { root }))
							.find({ root, fingerprint, input })
					})
					.rule((r) => {
						const requested = r.relation("fanSweepFanRequestedWith", {
							root: FanRequestedWith.fields.root,
							fingerprint: FanRequestedWith.fields.fingerprint,
							input: FanRequestedWith.fields.input
						})
						const { root, fingerprint, input } = g.v(requested, "requested")
						const { input: held } = g.v(FanRequestedWith, "held")
						return r
							.match(requested, { root, fingerprint, input })
							.match(FanRequestedWith, { root, fingerprint, input: held })
							.find({ root, fingerprint, input })
					})
			)
			.insert(
				FanRoot,
				g.query(fanGraph).rule((r) => {
					const requested = r.relation("fanSweepFanScope", {
						root: FanScope.fields.root,
						scope: FanScope.fields.scope
					})
					const { root, scope } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope })
						.where(
							g.Logic.eq(scope, root),
							g.Logic.eq(root, g.param("fanSweepScope", FanRoot.fields.root)),
							r.not(FanRoot, { root })
						)
						.find({
							root,
							kind: FanRootKind.handle("Sweep"),
							key: g.param("fanSweepKey", FanRoot.fields.key),
							at: g.param("denNow", FanRoot.fields.at)
						})
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanReadFanWantedInput: g.query(fanGraph).rule((r) => {
		const { root, scope, batch, size } = g.v(FanWantedInput, "fanWantedInput")
		return r
			.match(FanWantedInput, { root, scope, batch, size })
			.where(
				g.Logic.eq(root, g.param("root", FanWantedInput.fields.root)),
				g.Logic.eq(scope, g.param("scope", FanWantedInput.fields.scope))
			)
			.find({ root, scope, batch, size })
	}),
	fanOutputsWantedBatch: g.query(fanGraph).rule((r) => {
		const { root, scope, parent } = g.v(FanWithin, "within")
		const { step } = g.v(FanFinish, "finish")
		return r
			.match(FanWithin, { root, scope, parent, kind: "Batch" })
			.match(FanFinish, { root, scope, step })
			.match(FanBatchFinishOutput, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(parent, g.param("scope", FanScope.fields.scope))
			)
			.find({ step })
	}),
	fanInputsWantedBatch: g.query(fanGraph).rule((r) => {
		const { root, scope, parent } = g.v(FanWithin, "within")
		const { step } = g.v(FanFinish, "finish")
		const { batch, size } = g.v(FanBatchInput, "input")
		return r
			.match(FanWithin, { root, scope, parent, kind: "Batch" })
			.match(FanFinish, { root, scope, step })
			.match(FanBatchInput, { root, scope, batch, size })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(parent, g.param("scope", FanScope.fields.scope))
			)
			.find({ step, batch, size })
	}),
	fanFailuresWantedBatch: g.query(fanGraph).rule((r) => {
		const { root, scope, parent } = g.v(FanWithin, "within")
		const { step } = g.v(FanFinish, "finish")
		return r
			.match(FanWithin, { root, scope, parent, kind: "Batch" })
			.match(FanFinish, { root, scope, step })
			.match(FanResult, { root, step, outcome: "failed" })
			.where(
				g.Logic.eq(root, g.param("root", FanScope.fields.root)),
				g.Logic.eq(parent, g.param("scope", FanScope.fields.scope))
			)
			.find({ step })
	})
})

export const fanDenWorkload = g.workload(FanDen, fanDenPrograms)

export const fanCoordinatorPrograms = Object.freeze({
	fanHoldExclusive: g.ChangeSet.empty(fanCoordination).insert(FanExclusive, []),
	fanReleaseExclusive: g.ChangeSet.empty(fanCoordination).insert(FanReleased, []),
	fanSeatTurn: g
		.query(fanCoordination)
		.rule((r) => {
			const { kind, key, turn, scope, at } = g.v(FanExclusive, "fanExclusive")
			return r
				.match(FanExclusive, { kind, key, turn, scope, at })
				.where(
					g.Logic.eq(kind, g.param("kind", FanExclusive.fields.kind)),
					g.Logic.eq(key, g.param("key", FanExclusive.fields.key))
				)
				.find({ turn, scope, at })
		})
		.orderBy(["turn", "desc"])
		.take(1),
	fanReleasedOf: g.query(fanCoordination).rule((r) => {
		const { kind, key, turn } = g.v(FanReleased, "fanReleased")
		return r
			.match(FanReleased, { kind, key, turn })
			.where(
				g.Logic.eq(kind, g.param("kind", FanReleased.fields.kind)),
				g.Logic.eq(key, g.param("key", FanReleased.fields.key)),
				g.Logic.eq(turn, g.param("turn", FanReleased.fields.turn))
			)
			.find({ turn })
	}),
	fanExclusives: g.query(fanCoordination).rule((r) => {
		const { kind, key, turn, scope, at } = g.v(FanExclusive, "fanExclusive")
		return r
			.match(FanExclusive, { kind, key, turn, scope, at })
			.where(r.not(FanReleased, { kind, key, turn }))
			.find({ kind, key, turn, scope, at })
	}),
	fanPromoteFirst: g.clocked(
		g.ChangeSet.empty(fanCoordination).insert(
			FanServed,
			g.query(fanCoordination).rule((r) =>
				r
					.where(
						r.not(FanServed, {
							environment: g.param("environment", FanServed.fields.environment)
						})
					)
					.find({
						environment: g.param("environment", FanServed.fields.environment),
						at: g.param("denNow", FanServed.fields.at),
						deployment: g.param("deployment", FanServed.fields.deployment)
					})
			)
		),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanPromoteAfter: g.clocked(
		g.ChangeSet.empty(fanCoordination).insert(
			FanServed,
			g.query(fanCoordination).rule((r) => {
				const { environment, at: latest } = g.v(FanServed, "served")
				return r
					.match(
						fanLatestServed.bind({
							environment: g.param("environment", FanServed.fields.environment)
						}),
						{ environment, at: latest }
					)
					.where(g.Logic.eq(latest, g.param("after", FanServed.fields.at)))
					.find({
						environment,
						at: g.param("denNow", FanServed.fields.at),
						deployment: g.param("deployment", FanServed.fields.deployment)
					})
			})
		),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanPause: g.ChangeSet.empty(fanCoordination).insert(FanPaused, []),
	fanResume: g.ChangeSet.empty(fanCoordination).insert(FanResumed, []),
	fanPauseTurns: g.query(fanCoordination).rule((r) => {
		const { target, turn } = g.v(FanPaused, "fanPaused")
		return r.match(FanPaused, { target, turn }).find({ target, turn: r.max(turn) })
	}),
	fanPausedAll: g.query(fanCoordination).rule((r) => {
		const { target, turn } = g.v(FanPaused, "fanPaused")
		return r
			.match(FanPaused, { target, turn })
			.where(r.not(FanResumed, { target, turn }))
			.find({ target, turn })
	})
})

export const fanCoordinatorWorkload = g.workload(FanCoordinator, fanCoordinatorPrograms)

/** den's retiring role for the flow Fan: it clears finished roots' graphs, deleting every row of a root's graph but its record, under its root, and writes nothing else. */
export const FanRetirer = g.role(
	App,
	"fan_retirer",
	{ ...fanGraph.relations },
	{
		writes: {
			FanScope: "write",
			FanWithin: "write",
			FanExclusiveKey: "write",
			FanAdmitted: "write",
			FanSkipped: "write",
			FanStep: "write",
			FanStartStep: "write",
			FanStartScope: "write",
			FanFinish: "write",
			FanClaim: "write",
			FanEnded: "write",
			FanRetry: "write",
			FanFenced: "write",
			FanResult: "write",
			FanDone: "write",
			FanFailed: "write",
			FanHeld: "write",
			FanRefusal: "write",
			FanExhausted: "write",
			FanSquareInput: "write",
			FanDustInput: "write",
			FanMopInput: "write",
			FanBatchInput: "write",
			FanFanRunInput: "write",
			FanSweepInput: "write",
			FanWantedInput: "write",
			FanSquareOutput: "write",
			FanDustOutput: "write",
			FanMopOutput: "write",
			FanBatchFinishOutput: "write",
			FanFanRunFinishOutput: "write",
			FanSweepFinishOutput: "write",
			FanWantedFinishOutput: "write",
			FanSquareReadWeights: "write",
			FanHold: "write"
		},
		contexts: [],
		scope: {}
	}
)

export const fanRetirerPrograms = Object.freeze({
	fanRetire: g.ChangeSet.empty(fanGraph).deleteWhere({
		FanScope: { root: g.param("root", FanRoot.fields.root) },
		FanWithin: { root: g.param("root", FanRoot.fields.root) },
		FanExclusiveKey: { root: g.param("root", FanRoot.fields.root) },
		FanAdmitted: { root: g.param("root", FanRoot.fields.root) },
		FanSkipped: { root: g.param("root", FanRoot.fields.root) },
		FanStep: { root: g.param("root", FanRoot.fields.root) },
		FanStartStep: { root: g.param("root", FanRoot.fields.root) },
		FanStartScope: { root: g.param("root", FanRoot.fields.root) },
		FanFinish: { root: g.param("root", FanRoot.fields.root) },
		FanClaim: { root: g.param("root", FanRoot.fields.root) },
		FanEnded: { root: g.param("root", FanRoot.fields.root) },
		FanRetry: { root: g.param("root", FanRoot.fields.root) },
		FanFenced: { root: g.param("root", FanRoot.fields.root) },
		FanResult: { root: g.param("root", FanRoot.fields.root) },
		FanDone: { root: g.param("root", FanRoot.fields.root) },
		FanFailed: { root: g.param("root", FanRoot.fields.root) },
		FanHeld: { root: g.param("root", FanRoot.fields.root) },
		FanRefusal: { root: g.param("root", FanRoot.fields.root) },
		FanExhausted: { root: g.param("root", FanRoot.fields.root) },
		FanSquareInput: { root: g.param("root", FanRoot.fields.root) },
		FanDustInput: { root: g.param("root", FanRoot.fields.root) },
		FanMopInput: { root: g.param("root", FanRoot.fields.root) },
		FanBatchInput: { root: g.param("root", FanRoot.fields.root) },
		FanFanRunInput: { root: g.param("root", FanRoot.fields.root) },
		FanSweepInput: { root: g.param("root", FanRoot.fields.root) },
		FanWantedInput: { root: g.param("root", FanRoot.fields.root) },
		FanSquareOutput: { root: g.param("root", FanRoot.fields.root) },
		FanDustOutput: { root: g.param("root", FanRoot.fields.root) },
		FanMopOutput: { root: g.param("root", FanRoot.fields.root) },
		FanBatchFinishOutput: { root: g.param("root", FanRoot.fields.root) },
		FanFanRunFinishOutput: { root: g.param("root", FanRoot.fields.root) },
		FanSweepFinishOutput: { root: g.param("root", FanRoot.fields.root) },
		FanWantedFinishOutput: { root: g.param("root", FanRoot.fields.root) },
		FanSquareReadWeights: { root: g.param("root", FanRoot.fields.root) }
	})
})

export const fanRetirerWorkload = g.workload(FanRetirer, fanRetirerPrograms)

/** The commits and declared reads of the flow Fan, over its app role Loader, and a read of the database's instant that says the role's login is let in. */
export const fanCommitPrograms = Object.freeze({
	fanAuthenticated: g.clocked(
		g.query(fanGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	fanCommitSquare: g.ChangeSet.empty(fanGraph)
		.insert(FanResult, [])
		.insert(FanDone, [])
		.insert(FanHeld, [])
		.insert(FanSquareOutput, [])
		.insert(FanSquareReadWeights, [])
		.insertAll(g.recordsFacts(fanGraph, FanSquareReadWeightsRecords)([])),
	fanReadSquare: g.query(Loader).reads(declaredFlow.kinds[0].reads.named),
	fanCommitDust: g.ChangeSet.empty(fanGraph)
		.insert(FanResult, [])
		.insert(FanDone, [])
		.insert(FanHeld, [])
		.insert(FanDustOutput, []),
	fanCommitMop: g.ChangeSet.empty(fanGraph)
		.insert(FanResult, [])
		.insert(FanDone, [])
		.insert(FanHeld, [])
		.insert(FanMopOutput, []),
	fanCommitBatchFinish: g.ChangeSet.union(
		g.ChangeSet.empty(fanGraph)
			.insert(FanResult, [])
			.insert(FanDone, [])
			.insert(FanHeld, [])
			.insert(FanBatchFinishOutput, []),
		declaredFlow.kinds[1].finish.writes.changes(Loader)
	),
	fanCommitFanRunFinish: g.ChangeSet.union(
		g.ChangeSet.empty(fanGraph)
			.insert(FanResult, [])
			.insert(FanDone, [])
			.insert(FanHeld, [])
			.insert(FanFanRunFinishOutput, []),
		declaredFlow.kinds[2].finish.writes.changes(Loader)
	),
	fanCommitSweepFinish: g.ChangeSet.empty(fanGraph)
		.insert(FanResult, [])
		.insert(FanDone, [])
		.insert(FanHeld, [])
		.insert(FanSweepFinishOutput, []),
	fanCommitWantedFinish: g.ChangeSet.union(
		g.ChangeSet.empty(fanGraph)
			.insert(FanResult, [])
			.insert(FanDone, [])
			.insert(FanHeld, [])
			.insert(FanWantedFinishOutput, []),
		declaredFlow.kinds[6].finish.writes.changes(Loader)
	)
})

export const fanCommits = g.workload(Loader, fanCommitPrograms)

/** The requests of the flow's roots the app's own write starts, each a ChangeSet the app's write commits beside its own: over the flow's graph, unioned with it, or, for a root whose input derives from its key, over the app's schema, sequenced after the strata whose facts it derives from. */
export const fanRequests = Object.freeze({
	Wanted: g.ChangeSet.empty(App)
		.insert(
			FanScope,
			g.query(App).rule((r) => {
				const requested = r.relation("fanWantedFanScope", {
					root: FanScope.fields.root,
					scope: FanScope.fields.scope
				})
				const { root, scope } = g.v(requested, "requested")
				const derived = declaredFlow.kinds[6].from.read.bind({
					batch: g.param("fanWantedKeyBatch", FanWantedKey.fields.batch)
				})
				const { batch: derivedBatch, size: derivedSize } = g.v(derived, "derived")
				return r
					.match(requested, { root, scope })
					.match(derived, { batch: derivedBatch, size: derivedSize })
					.where(r.not(FanRoot, { root }))
					.find({ root, scope })
			})
		)
		.insert(
			FanExclusiveKey,
			g.query(App).rule((r) => {
				const requested = r.relation("fanWantedFanExclusiveKey", {
					root: FanExclusiveKey.fields.root,
					scope: FanExclusiveKey.fields.scope,
					key: FanExclusiveKey.fields.key,
					id: FanExclusiveKey.fields.id
				})
				const { root, scope, key, id } = g.v(requested, "requested")
				const derived = declaredFlow.kinds[6].from.read.bind({
					batch: g.param("fanWantedKeyBatch", FanWantedKey.fields.batch)
				})
				const { batch: derivedBatch, size: derivedSize } = g.v(derived, "derived")
				return r
					.match(requested, { root, scope, key, id })
					.match(derived, { batch: derivedBatch, size: derivedSize })
					.where(r.not(FanRoot, { root }))
					.find({ root, scope, key, id, at: g.param("denNow", FanExclusiveKey.fields.at) })
			})
		)
		.insert(
			FanWantedKey,
			g.query(App).rule((r) => {
				const requested = r.relation("fanWantedFanScope", {
					root: FanScope.fields.root,
					scope: FanScope.fields.scope
				})
				const { root, scope } = g.v(requested, "requested")
				const derived = declaredFlow.kinds[6].from.read.bind({
					batch: g.param("fanWantedKeyBatch", FanWantedKey.fields.batch)
				})
				const { batch: derivedBatch, size: derivedSize } = g.v(derived, "derived")
				return r
					.match(requested, { root, scope })
					.match(derived, { batch: derivedBatch, size: derivedSize })
					.where(g.Logic.eq(scope, root), r.not(FanRoot, { root }))
					.find({ root, batch: g.param("fanWantedKeyBatch", FanWantedKey.fields.batch) })
			})
		)
		.insert(
			FanWantedInput,
			g.query(App).rule((r) => {
				const requested = r.relation("fanWantedFanScope", {
					root: FanScope.fields.root,
					scope: FanScope.fields.scope
				})
				const { root, scope } = g.v(requested, "requested")
				const derived = declaredFlow.kinds[6].from.read.bind({
					batch: g.param("fanWantedKeyBatch", FanWantedKey.fields.batch)
				})
				const { batch: derivedBatch, size: derivedSize } = g.v(derived, "derived")
				return r
					.match(requested, { root, scope })
					.match(derived, { batch: derivedBatch, size: derivedSize })
					.where(g.Logic.eq(scope, root), r.not(FanRoot, { root }))
					.find({ scope, root, batch: derivedBatch, size: derivedSize })
			})
		)
		.insert(
			FanRoot,
			g.query(App).rule((r) => {
				const requested = r.relation("fanWantedFanScope", {
					root: FanScope.fields.root,
					scope: FanScope.fields.scope
				})
				const { root, scope } = g.v(requested, "requested")
				const derived = declaredFlow.kinds[6].from.read.bind({
					batch: g.param("fanWantedKeyBatch", FanWantedKey.fields.batch)
				})
				const { batch: derivedBatch, size: derivedSize } = g.v(derived, "derived")
				return r
					.match(requested, { root, scope })
					.match(derived, { batch: derivedBatch, size: derivedSize })
					.where(
						g.Logic.eq(scope, root),
						g.Logic.eq(root, g.param("fanWantedScope", FanRoot.fields.root)),
						r.not(FanRoot, { root })
					)
					.find({
						root,
						kind: FanRootKind.handle("Wanted"),
						key: g.param("fanWantedKey", FanRoot.fields.key),
						at: g.param("denNow", FanRoot.fields.at)
					})
			})
		)
})

/** What each of the flow's requests inserts, by its root: a role whose write composes a request inserts these beside its write's own, and none of den's step commits; its writes record, spread beside the role's own, names each relation once. */
export const fanRequestWrites = Object.freeze({
	Wanted: {
		FanScope: "insert",
		FanExclusiveKey: "insert",
		FanWantedKey: "insert",
		FanWantedInput: "insert",
		FanRoot: "insert"
	} as const
})
