import { DenDelay, DenInstant, denInstantKey } from "@bjornpagen/den/lower/keys"
/** The programs den lowered the flow Chain to, over its fragments, and its roles over the schema App; `den generate` writes them, and nothing edits them. */
import * as g from "@bjornpagen/grizzle"
import { Array as Arr } from "effect"
import { App } from "#integration/slice/app.ts"
import { chain as declaredFlow } from "#integration/slice/flows.ts"
import {
	ChainKind,
	ChainRootKind,
	ChainOutcome,
	ChainRetryWhy,
	ChainPausable,
	ChainPageInputFeed,
	ChainPageInputFrom,
	ChainChainRunInputFeed,
	ChainOrderedInputFeed,
	ChainPageOutputNext,
	ChainScope,
	ChainRoot,
	ChainRequestedWith,
	ChainAdmitted,
	ChainSkipped,
	ChainStep,
	ChainStartStep,
	ChainFinish,
	ChainClaim,
	ChainEnded,
	ChainRetry,
	ChainFenced,
	ChainResult,
	ChainDone,
	ChainFailed,
	ChainHeld,
	ChainRefusal,
	ChainExhausted,
	ChainPageInput,
	ChainPageInputFromStart,
	ChainPageInputFromAfter,
	ChainChainRunInput,
	ChainOrderedInput,
	ChainPageOutput,
	ChainPageOutputNextLast,
	ChainPageOutputNextNext,
	ChainChainRunFinishOutput,
	ChainOrderedFinishOutput,
	ChainNext,
	ChainPageReadWeights,
	ChainPageReadEarlier,
	ChainPageReadTree,
	ChainPaused,
	ChainResumed,
	ChainServed,
	ChainPageReadWeightsRecords,
	ChainPageReadEarlierRecords,
	ChainPageReadTreeRecords,
	chainGraph,
	chainCoordination
} from "#integration/slice/generated/chain.fragment.ts"
import { Loader } from "#integration/slice/roles.ts"

/** den's role for the flow Chain: the database's instant, claims, retries, fenced attempts, failures, admissions, requests, and every read the scheduler makes. It holds the graph, the coordination group's chains and the steps and results of the flows its preconditions name, writing only the graph, so the scheduler's snapshot reads all of them in one statement. */
export const ChainDen = g.role(
	App,
	"chain_den",
	{ ...chainGraph.relations, ChainPaused, ChainResumed, ChainServed },
	{
		writes: {
			ChainScope: "insert",
			ChainRoot: "insert",
			ChainRequestedWith: "insert",
			ChainAdmitted: "insert",
			ChainSkipped: "insert",
			ChainStep: "insert",
			ChainStartStep: "insert",
			ChainFinish: "insert",
			ChainClaim: "insert",
			ChainEnded: "insert",
			ChainRetry: "insert",
			ChainFenced: "insert",
			ChainResult: "insert",
			ChainDone: "insert",
			ChainFailed: "insert",
			ChainHeld: "insert",
			ChainRefusal: "insert",
			ChainExhausted: "insert",
			ChainPageInput: "insert",
			ChainPageInputFromStart: "insert",
			ChainPageInputFromAfter: "insert",
			ChainChainRunInput: "insert",
			ChainOrderedInput: "insert",
			ChainChainRunFinishOutput: "insert",
			ChainOrderedFinishOutput: "insert",
			ChainPageReadWeights: "insert",
			ChainPageReadEarlier: "insert",
			ChainPageReadTree: "insert",
			...g.writesUnder(
				"insert",
				Arr.map(ChainPageReadWeightsRecords.relations, (rel) => rel.name)
			),
			...g.writesUnder(
				"insert",
				Arr.map(ChainPageReadEarlierRecords.relations, (rel) => rel.name)
			),
			...g.writesUnder(
				"insert",
				Arr.map(ChainPageReadTreeRecords.relations, (rel) => rel.name)
			)
		},
		contexts: [],
		scope: {}
	}
)

/** den's coordinator role for the flow Chain: the turns of its exclusivity seats and pauses. It holds the coordination group's rosters and relations whole, no role holding a closed relation, and no live hold, which only den's role reads, over the graph it holds. */
export const ChainCoordinator = g.role(
	App,
	"chain_coordinator",
	{
		ChainKind,
		ChainRootKind,
		ChainOutcome,
		ChainRetryWhy,
		ChainPausable,
		ChainPageInputFeed,
		ChainPageInputFrom,
		ChainChainRunInputFeed,
		ChainOrderedInputFeed,
		ChainPageOutputNext,
		ChainPaused,
		ChainResumed,
		ChainServed
	},
	{
		writes: { ChainPaused: "insert", ChainResumed: "insert", ChainServed: "insert" },
		contexts: [],
		scope: {}
	}
)

const chainPendingRead = g.query(ChainDen).rule((r) => {
	const { root, step, kind, scope, due } = g.v(ChainStep, "step")
	return r
		.match(ChainStep, { root, step, kind, scope, due })
		.where(r.not(ChainResult, { root, step }))
		.find({ root, step, kind, scope, due })
})

const chainRequestedRead = g.query(ChainDen).rule((r) => {
	const { scope } = g.v(ChainScope, "scope")
	return r
		.match(ChainRoot, { root: scope })
		.match(ChainScope, { root: scope, scope })
		.where(
			r.not(ChainAdmitted, { root: scope, scope }),
			r.not(ChainSkipped, { root: scope, scope })
		)
		.find({ scope })
})

const chainRunningRead = g.query(ChainDen).rule((r) => {
	const { root, scope, step } = g.v(ChainFinish, "finish")
	return r
		.match(ChainFinish, { root, scope, step })
		.where(r.not(ChainResult, { root, step }))
		.find({ scope })
})

const chainLatestServed = g.query(chainCoordination).rule((r) => {
	const { environment, at } = g.v(ChainServed, "served")
	return r
		.match(ChainServed, { environment, at })
		.where(g.Logic.eq(environment, g.param("environment", ChainServed.fields.environment)))
		.find({ environment, at: r.max(at) })
})

export const chainDenPrograms = Object.freeze({
	chainNow: g.clocked(
		g.query(chainGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainReading: g.clocked(
		g.query(ChainDen).reads({
			now: g.query(chainGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
			serving: g.query(ChainDen).rule((r) => {
				const { environment, at, deployment } = g.v(ChainServed, "served")
				return r
					.match(
						chainLatestServed.bind({
							environment: g.param("environment", ChainServed.fields.environment)
						}),
						{ environment, at }
					)
					.match(ChainServed, { environment, at, deployment })
					.find({ deployment, at })
			})
		}),
		{ "now.denNow": { unit: "millis", keys: [denInstantKey] } }
	),
	chainClaim: g.clocked(
		g.ChangeSet.empty(chainGraph)
			.insertAllComputed(
				{ ChainClaim: [] },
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
			.insert(ChainEnded, [])
			.read("held", (delta) =>
				g.query(chainGraph).rule((r) => {
					const { step, root, attempt } = g.v(delta.added(ChainClaim), "added")
					return r
						.match(delta.added(ChainClaim), { step, root, attempt })
						.find({ step, root, attempt })
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainRetry: g.clocked(
		g.ChangeSet.empty(chainGraph)
			.insert(ChainEnded, [])
			.insert(
				ChainRetry,
				g.query(chainGraph).rule((r) =>
					r.find({
						step: g.param("step", ChainRetry.fields.step),
						attempt: g.param("attempt", ChainRetry.fields.attempt),
						at: g.Type.cast(
							g.Num.add(
								g.Type.base(g.param("denNow", DenInstant)),
								g.Type.base(g.param("delay", DenDelay))
							),
							DenInstant,
							denInstantKey
						),
						why: g.param("why", ChainRetry.fields.why),
						root: g.param("root", ChainRetry.fields.root)
					})
				)
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainFence: g.ChangeSet.empty(chainGraph).insert(ChainEnded, []).insert(ChainFenced, []),
	chainRefuse: g.ChangeSet.empty(chainGraph)
		.insert(ChainResult, [])
		.insert(ChainFailed, [])
		.insert(ChainHeld, [])
		.insert(ChainRefusal, []),
	chainExhaust: g.ChangeSet.empty(chainGraph)
		.insert(ChainResult, [])
		.insert(ChainFailed, [])
		.insert(ChainHeld, [])
		.insert(ChainExhausted, []),
	chainAdmit: g.clocked(
		g.ChangeSet.empty(chainGraph)
			.insert(ChainAdmitted, [])
			.insert(ChainFinish, [])
			.insert(ChainStartStep, [])
			.insert(ChainScope, [])
			.insert(ChainPageInput, [])
			.insert(ChainPageInputFromStart, [])
			.insert(ChainPageInputFromAfter, [])
			.insert(
				ChainStep,
				g.query(chainGraph).rule((r) => {
					const steps = r.relation("steps", {
						step: ChainStep.fields.step,
						kind: ChainStep.fields.kind,
						scope: ChainStep.fields.scope,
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
						root: g.param("root", ChainStep.fields.root)
					})
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainSkip: g.ChangeSet.empty(chainGraph).insert(ChainSkipped, []),
	chainSkippedOf: g.query(chainGraph).rule((r) => {
		const { root, scope, by } = g.v(ChainSkipped, "chainSkipped")
		return r
			.match(ChainSkipped, { root, scope, by })
			.where(
				g.Logic.eq(root, g.param("root", ChainSkipped.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainSkipped.fields.scope))
			)
			.find({ root, scope, by })
	}),
	chainStepOf: g.query(chainGraph).rule((r) => {
		const { root, step, kind, scope, due } = g.v(ChainStep, "chainStep")
		return r
			.match(ChainStep, { root, step, kind, scope, due })
			.where(
				g.Logic.eq(root, g.param("root", ChainStep.fields.root)),
				g.Logic.eq(step, g.param("step", ChainStep.fields.step))
			)
			.find({ root, step, kind, scope, due })
	}),
	chainResultOf: g.query(chainGraph).rule((r) => {
		const { root, step, outcome } = g.v(ChainResult, "chainResult")
		return r
			.match(ChainResult, { root, step, outcome })
			.where(
				g.Logic.eq(root, g.param("root", ChainResult.fields.root)),
				g.Logic.eq(step, g.param("step", ChainResult.fields.step))
			)
			.find({ root, step, outcome })
	}),
	chainHeldOf: g.query(chainGraph).rule((r) => {
		const { root, step, attempt } = g.v(ChainHeld, "chainHeld")
		return r
			.match(ChainHeld, { root, step, attempt })
			.where(
				g.Logic.eq(root, g.param("root", ChainHeld.fields.root)),
				g.Logic.eq(step, g.param("step", ChainHeld.fields.step))
			)
			.find({ root, step, attempt })
	}),
	chainAdmittedOf: g.query(chainGraph).rule((r) => {
		const { root, scope } = g.v(ChainAdmitted, "chainAdmitted")
		return r
			.match(ChainAdmitted, { root, scope })
			.where(
				g.Logic.eq(root, g.param("root", ChainAdmitted.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainAdmitted.fields.scope))
			)
			.find({ root, scope })
	}),
	chainRootOf: g.query(chainGraph).rule((r) => {
		const { kind, key, at } = g.v(ChainRoot, "root")
		const { scope } = g.v(ChainScope, "scope")
		return r
			.match(ChainRoot, { root: scope, kind, key, at })
			.match(ChainScope, { root: scope, scope })
			.where(g.Logic.eq(scope, g.param("root", ChainRoot.fields.root)))
			.find({ scope, kind, key, at })
	}),
	chainFinishedRoots: g
		.query(chainGraph)
		.rule((r) => {
			const { scope, step } = g.v(ChainFinish, "finish")
			return r
				.match(ChainFinish, { root: scope, scope, step })
				.match(ChainResult, { root: scope, step })
				.find({ scope })
		})
		.rule((r) => {
			const { scope } = g.v(ChainSkipped, "skipped")
			return r.match(ChainSkipped, { root: scope, scope }).find({ scope })
		}),
	chainClaimsOf: g.query(chainGraph).rule((r) => {
		const { root, step, attempt, until } = g.v(ChainClaim, "claim")
		return r
			.match(ChainClaim, { root, step, attempt, until })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(step, g.param("step", ChainStep.fields.step))
			)
			.find({ step, attempt, until })
	}),
	chainRetriesOf: g.query(chainGraph).rule((r) => {
		const { root, step, attempt, at, why } = g.v(ChainRetry, "retry")
		return r
			.match(ChainRetry, { root, step, attempt, at, why })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(step, g.param("step", ChainStep.fields.step))
			)
			.find({ step, attempt, at, why })
	}),
	chainFencedOf: g.query(chainGraph).rule((r) => {
		const { root, step, attempt } = g.v(ChainFenced, "fenced")
		return r
			.match(ChainFenced, { root, step, attempt })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(step, g.param("step", ChainStep.fields.step))
			)
			.find({ step, attempt })
	}),
	chainUnendedSteps: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		return r
			.match(ChainStep, { root, step, scope })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope)),
				r.not(ChainResult, { root, step }),
				r.not(ChainFinish, { root, scope, step })
			)
			.find({ step })
	}),
	chainFinished: g.query(chainGraph).rule((r) => {
		const { root, scope, step } = g.v(ChainFinish, "finish")
		return r
			.match(ChainFinish, { root, scope, step })
			.match(ChainResult, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step })
	}),
	chainPending: chainPendingRead,
	chainRequested: chainRequestedRead,
	chainRunning: chainRunningRead,
	chainSnapshot: g.query(ChainDen).reads({
		steps: chainPendingRead,
		claims: g.query(ChainDen).rule((r) => {
			const { root, step, attempt, until } = g.v(ChainClaim, "claim")
			return r
				.match(ChainClaim, { root, step, attempt, until })
				.where(r.not(ChainResult, { root, step }))
				.find({ step, attempt, until })
		}),
		retries: g.query(ChainDen).rule((r) => {
			const { root, step, attempt, at, why } = g.v(ChainRetry, "retry")
			return r
				.match(ChainRetry, { root, step, attempt, at, why })
				.where(r.not(ChainResult, { root, step }))
				.find({ step, attempt, at, why })
		}),
		fenced: g.query(ChainDen).rule((r) => {
			const { root, step, attempt } = g.v(ChainFenced, "fenced")
			return r
				.match(ChainFenced, { root, step, attempt })
				.where(r.not(ChainResult, { root, step }))
				.find({ step, attempt })
		}),
		requested: chainRequestedRead,
		running: chainRunningRead,
		roots: g.query(ChainDen).rule((r) => {
			const { kind, key, at } = g.v(ChainRoot, "root")
			const { scope } = g.v(ChainScope, "scope")
			return r
				.match(ChainRoot, { root: scope, kind, key, at })
				.match(ChainScope, { root: scope, scope })
				.find({ scope, kind, key, at })
		}),
		paused: g.query(ChainDen).rule((r) => {
			const { target, turn } = g.v(ChainPaused, "chainPaused")
			return r
				.match(ChainPaused, { target, turn })
				.where(r.not(ChainResumed, { target, turn }))
				.find({ target, turn })
		})
	}),
	chainReadChainPageInput: g.query(chainGraph).rule((r) => {
		const { root, step, feed, seq, pages, from } = g.v(ChainPageInput, "chainPageInput")
		return r
			.match(ChainPageInput, { root, step, feed, seq, pages, from })
			.where(
				g.Logic.eq(root, g.param("root", ChainPageInput.fields.root)),
				g.Logic.eq(step, g.param("step", ChainPageInput.fields.step))
			)
			.find({ root, step, feed, seq, pages, from })
	}),
	chainReadChainPageInputFromStart: g.query(chainGraph).rule((r) => {
		const { root, step } = g.v(ChainPageInputFromStart, "chainPageInputFromStart")
		return r
			.match(ChainPageInputFromStart, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", ChainPageInputFromStart.fields.root)),
				g.Logic.eq(step, g.param("step", ChainPageInputFromStart.fields.step))
			)
			.find({ root, step })
	}),
	chainReadChainPageInputFromAfter: g.query(chainGraph).rule((r) => {
		const { root, step, cursor } = g.v(ChainPageInputFromAfter, "chainPageInputFromAfter")
		return r
			.match(ChainPageInputFromAfter, { root, step, cursor })
			.where(
				g.Logic.eq(root, g.param("root", ChainPageInputFromAfter.fields.root)),
				g.Logic.eq(step, g.param("step", ChainPageInputFromAfter.fields.step))
			)
			.find({ root, step, cursor })
	}),
	chainReadChainChainRunInput: g.query(chainGraph).rule((r) => {
		const { root, scope, feed, pages } = g.v(ChainChainRunInput, "chainChainRunInput")
		return r
			.match(ChainChainRunInput, { root, scope, feed, pages })
			.where(
				g.Logic.eq(root, g.param("root", ChainChainRunInput.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainChainRunInput.fields.scope))
			)
			.find({ root, scope, feed, pages })
	}),
	chainRequestChainRun: g.clocked(
		g.ChangeSet.empty(chainGraph)
			.insert(
				ChainScope,
				g.query(chainGraph).rule((r) => {
					const requested = r.relation("chainChainRunChainScope", {
						root: ChainScope.fields.root,
						scope: ChainScope.fields.scope
					})
					const { root, scope } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope })
						.where(r.not(ChainRoot, { root }))
						.find({ root, scope })
				})
			)
			.insert(
				ChainChainRunInput,
				g.query(chainGraph).rule((r) => {
					const requested = r.relation("chainChainRunChainChainRunInput", {
						root: ChainChainRunInput.fields.root,
						scope: ChainChainRunInput.fields.scope,
						feed: ChainChainRunInput.fields.feed,
						pages: ChainChainRunInput.fields.pages
					})
					const { root, scope, feed, pages } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope, feed, pages })
						.where(r.not(ChainRoot, { root }))
						.find({ root, scope, feed, pages })
				})
			)
			.insert(
				ChainRequestedWith,
				g
					.query(chainGraph)
					.rule((r) => {
						const requested = r.relation("chainChainRunChainRequestedWith", {
							root: ChainRequestedWith.fields.root,
							fingerprint: ChainRequestedWith.fields.fingerprint,
							input: ChainRequestedWith.fields.input
						})
						const { root, fingerprint, input } = g.v(requested, "requested")
						return r
							.match(requested, { root, fingerprint, input })
							.where(r.not(ChainRoot, { root }))
							.find({ root, fingerprint, input })
					})
					.rule((r) => {
						const requested = r.relation("chainChainRunChainRequestedWith", {
							root: ChainRequestedWith.fields.root,
							fingerprint: ChainRequestedWith.fields.fingerprint,
							input: ChainRequestedWith.fields.input
						})
						const { root, fingerprint, input } = g.v(requested, "requested")
						const { input: held } = g.v(ChainRequestedWith, "held")
						return r
							.match(requested, { root, fingerprint, input })
							.match(ChainRequestedWith, { root, fingerprint, input: held })
							.find({ root, fingerprint, input })
					})
			)
			.insert(
				ChainRoot,
				g.query(chainGraph).rule((r) => {
					const requested = r.relation("chainChainRunChainScope", {
						root: ChainScope.fields.root,
						scope: ChainScope.fields.scope
					})
					const { root, scope } = g.v(requested, "requested")
					return r
						.match(requested, { root, scope })
						.where(
							g.Logic.eq(scope, root),
							g.Logic.eq(root, g.param("chainChainRunScope", ChainRoot.fields.root)),
							r.not(ChainRoot, { root })
						)
						.find({
							root,
							kind: ChainRootKind.handle("ChainRun"),
							key: g.param("chainChainRunKey", ChainRoot.fields.key),
							at: g.param("denNow", ChainRoot.fields.at)
						})
				})
			),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainOutputsChainRunPage: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		const { seq, items, earlier, next } = g.v(ChainPageOutput, "output")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageOutput, { root, step, seq, items, earlier, next })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step, seq, items, earlier, next })
	}),
	chainOutputsChainRunPageNextLast: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageOutputNextLast, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step })
	}),
	chainOutputsChainRunPageNextNext: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		const { cursor } = g.v(ChainPageOutputNextNext, "part")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageOutputNextNext, { root, step, cursor })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step, cursor })
	}),
	chainInputsChainRunPage: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		const { feed, seq, pages, from } = g.v(ChainPageInput, "input")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageInput, { root, step, feed, seq, pages, from })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step, feed, seq, pages, from })
	}),
	chainInputsChainRunPageFromStart: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageInputFromStart, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step })
	}),
	chainInputsChainRunPageFromAfter: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		const { cursor } = g.v(ChainPageInputFromAfter, "part")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageInputFromAfter, { root, step, cursor })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step, cursor })
	}),
	chainFailuresChainRunPage: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainResult, { root, step, outcome: "failed" })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step })
	}),
	chainReadChainOrderedInput: g.query(chainGraph).rule((r) => {
		const { root, scope, feed, pages } = g.v(ChainOrderedInput, "chainOrderedInput")
		return r
			.match(ChainOrderedInput, { root, scope, feed, pages })
			.where(
				g.Logic.eq(root, g.param("root", ChainOrderedInput.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainOrderedInput.fields.scope))
			)
			.find({ root, scope, feed, pages })
	}),
	chainOutputsOrderedPage: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		const { seq, items, earlier, next } = g.v(ChainPageOutput, "output")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageOutput, { root, step, seq, items, earlier, next })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step, seq, items, earlier, next })
	}),
	chainOutputsOrderedPageNextLast: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageOutputNextLast, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step })
	}),
	chainOutputsOrderedPageNextNext: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		const { cursor } = g.v(ChainPageOutputNextNext, "part")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageOutputNextNext, { root, step, cursor })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step, cursor })
	}),
	chainInputsOrderedPage: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		const { feed, seq, pages, from } = g.v(ChainPageInput, "input")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageInput, { root, step, feed, seq, pages, from })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step, feed, seq, pages, from })
	}),
	chainInputsOrderedPageFromStart: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageInputFromStart, { root, step })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step })
	}),
	chainInputsOrderedPageFromAfter: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		const { cursor } = g.v(ChainPageInputFromAfter, "part")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainPageInputFromAfter, { root, step, cursor })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step, cursor })
	}),
	chainFailuresOrderedPage: g.query(chainGraph).rule((r) => {
		const { root, step, scope } = g.v(ChainStep, "step")
		return r
			.match(ChainStep, { root, step, kind: "Page", scope })
			.match(ChainResult, { root, step, outcome: "failed" })
			.where(
				g.Logic.eq(root, g.param("root", ChainScope.fields.root)),
				g.Logic.eq(scope, g.param("scope", ChainScope.fields.scope))
			)
			.find({ step })
	})
})

export const chainDenWorkload = g.workload(ChainDen, chainDenPrograms)

export const chainCoordinatorPrograms = Object.freeze({
	chainPromoteFirst: g.clocked(
		g.ChangeSet.empty(chainCoordination).insert(
			ChainServed,
			g.query(chainCoordination).rule((r) =>
				r
					.where(
						r.not(ChainServed, {
							environment: g.param("environment", ChainServed.fields.environment)
						})
					)
					.find({
						environment: g.param("environment", ChainServed.fields.environment),
						at: g.param("denNow", ChainServed.fields.at),
						deployment: g.param("deployment", ChainServed.fields.deployment)
					})
			)
		),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainPromoteAfter: g.clocked(
		g.ChangeSet.empty(chainCoordination).insert(
			ChainServed,
			g.query(chainCoordination).rule((r) => {
				const { environment, at: latest } = g.v(ChainServed, "served")
				return r
					.match(
						chainLatestServed.bind({
							environment: g.param("environment", ChainServed.fields.environment)
						}),
						{ environment, at: latest }
					)
					.where(g.Logic.eq(latest, g.param("after", ChainServed.fields.at)))
					.find({
						environment,
						at: g.param("denNow", ChainServed.fields.at),
						deployment: g.param("deployment", ChainServed.fields.deployment)
					})
			})
		),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainPause: g.ChangeSet.empty(chainCoordination).insert(ChainPaused, []),
	chainResume: g.ChangeSet.empty(chainCoordination).insert(ChainResumed, []),
	chainPauseTurns: g.query(chainCoordination).rule((r) => {
		const { target, turn } = g.v(ChainPaused, "chainPaused")
		return r.match(ChainPaused, { target, turn }).find({ target, turn: r.max(turn) })
	}),
	chainPausedAll: g.query(chainCoordination).rule((r) => {
		const { target, turn } = g.v(ChainPaused, "chainPaused")
		return r
			.match(ChainPaused, { target, turn })
			.where(r.not(ChainResumed, { target, turn }))
			.find({ target, turn })
	})
})

export const chainCoordinatorWorkload = g.workload(ChainCoordinator, chainCoordinatorPrograms)

/** den's retiring role for the flow Chain: it clears finished roots' graphs, deleting every row of a root's graph but its record, under its root, and writes nothing else. */
export const ChainRetirer = g.role(
	App,
	"chain_retirer",
	{ ...chainGraph.relations },
	{
		writes: {
			ChainScope: "write",
			ChainAdmitted: "write",
			ChainSkipped: "write",
			ChainStep: "write",
			ChainStartStep: "write",
			ChainFinish: "write",
			ChainClaim: "write",
			ChainEnded: "write",
			ChainRetry: "write",
			ChainFenced: "write",
			ChainResult: "write",
			ChainDone: "write",
			ChainFailed: "write",
			ChainHeld: "write",
			ChainRefusal: "write",
			ChainExhausted: "write",
			ChainPageInput: "write",
			ChainPageInputFromStart: "write",
			ChainPageInputFromAfter: "write",
			ChainChainRunInput: "write",
			ChainOrderedInput: "write",
			ChainPageOutput: "write",
			ChainPageOutputNextLast: "write",
			ChainPageOutputNextNext: "write",
			ChainChainRunFinishOutput: "write",
			ChainOrderedFinishOutput: "write",
			ChainNext: "write",
			ChainPageReadWeights: "write",
			ChainPageReadEarlier: "write",
			ChainPageReadTree: "write"
		},
		contexts: [],
		scope: {}
	}
)

export const chainRetirerPrograms = Object.freeze({
	chainRetire: g.ChangeSet.empty(chainGraph).deleteWhere({
		ChainScope: { root: g.param("root", ChainRoot.fields.root) },
		ChainAdmitted: { root: g.param("root", ChainRoot.fields.root) },
		ChainSkipped: { root: g.param("root", ChainRoot.fields.root) },
		ChainStep: { root: g.param("root", ChainRoot.fields.root) },
		ChainStartStep: { root: g.param("root", ChainRoot.fields.root) },
		ChainFinish: { root: g.param("root", ChainRoot.fields.root) },
		ChainClaim: { root: g.param("root", ChainRoot.fields.root) },
		ChainEnded: { root: g.param("root", ChainRoot.fields.root) },
		ChainRetry: { root: g.param("root", ChainRoot.fields.root) },
		ChainFenced: { root: g.param("root", ChainRoot.fields.root) },
		ChainResult: { root: g.param("root", ChainRoot.fields.root) },
		ChainDone: { root: g.param("root", ChainRoot.fields.root) },
		ChainFailed: { root: g.param("root", ChainRoot.fields.root) },
		ChainHeld: { root: g.param("root", ChainRoot.fields.root) },
		ChainRefusal: { root: g.param("root", ChainRoot.fields.root) },
		ChainExhausted: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageInput: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageInputFromStart: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageInputFromAfter: { root: g.param("root", ChainRoot.fields.root) },
		ChainChainRunInput: { root: g.param("root", ChainRoot.fields.root) },
		ChainOrderedInput: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageOutput: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageOutputNextLast: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageOutputNextNext: { root: g.param("root", ChainRoot.fields.root) },
		ChainChainRunFinishOutput: { root: g.param("root", ChainRoot.fields.root) },
		ChainOrderedFinishOutput: { root: g.param("root", ChainRoot.fields.root) },
		ChainNext: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageReadWeights: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageReadEarlier: { root: g.param("root", ChainRoot.fields.root) },
		ChainPageReadTree: { root: g.param("root", ChainRoot.fields.root) }
	})
})

export const chainRetirerWorkload = g.workload(ChainRetirer, chainRetirerPrograms)

/** The commits and declared reads of the flow Chain, over its app role Loader, and a read of the database's instant that says the role's login is let in. */
export const chainCommitPrograms = Object.freeze({
	chainAuthenticated: g.clocked(
		g.query(chainGraph).rule((r) => r.find({ now: g.param("denNow", DenInstant) })),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainCommitPage: g.clocked(
		g.ChangeSet.union(
			g.ChangeSet.empty(chainGraph)
				.insert(ChainResult, [])
				.insert(ChainDone, [])
				.insert(ChainHeld, [])
				.insert(ChainPageOutput, [])
				.insert(ChainPageOutputNextLast, [])
				.insert(ChainPageOutputNextNext, [])
				.insert(ChainPageReadWeights, [])
				.insert(ChainPageReadEarlier, [])
				.insert(ChainPageReadTree, [])
				.insert(ChainScope, [])
				.insert(ChainAdmitted, [])
				.insert(ChainFinish, [])
				.insert(ChainStartStep, [])
				.insert(ChainPageInput, [])
				.insert(ChainPageInputFromStart, [])
				.insert(ChainPageInputFromAfter, [])
				.insert(ChainNext, [])
				.insertAll(g.recordsFacts(chainGraph, ChainPageReadWeightsRecords)([]))
				.insertAll(g.recordsFacts(chainGraph, ChainPageReadEarlierRecords)([]))
				.insertAll(g.recordsFacts(chainGraph, ChainPageReadTreeRecords)([]))
				.insert(
					ChainStep,
					g.query(chainGraph).rule((r) => {
						const steps = r.relation("steps", {
							step: ChainStep.fields.step,
							kind: ChainStep.fields.kind,
							scope: ChainStep.fields.scope,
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
							root: g.param("root", ChainStep.fields.root)
						})
					})
				),
			declaredFlow.kinds[0].writes.changes(Loader)
		),
		{ denNow: { unit: "millis", keys: [denInstantKey] } }
	),
	chainReadPage: g.query(Loader).reads(declaredFlow.kinds[0].reads.named),
	chainCommitChainRunFinish: g.ChangeSet.union(
		g.ChangeSet.empty(chainGraph)
			.insert(ChainResult, [])
			.insert(ChainDone, [])
			.insert(ChainHeld, [])
			.insert(ChainChainRunFinishOutput, []),
		declaredFlow.kinds[1].finish.writes.changes(Loader)
	),
	chainCommitOrderedFinish: g.ChangeSet.union(
		g.ChangeSet.empty(chainGraph)
			.insert(ChainResult, [])
			.insert(ChainDone, [])
			.insert(ChainHeld, [])
			.insert(ChainOrderedFinishOutput, []),
		declaredFlow.kinds[2].finish.writes.changes(Loader)
	)
})

export const chainCommits = g.workload(Loader, chainCommitPrograms)

/** The requests of the flow's roots the app's own write starts, each a ChangeSet the app's write commits beside its own: over the flow's graph, unioned with it, or, for a root whose input derives from its key, over the app's schema, sequenced after the strata whose facts it derives from. */
export const chainRequests = Object.freeze({
	Ordered: g.ChangeSet.empty(chainGraph)
		.insert(
			ChainScope,
			g.query(chainGraph).rule((r) => {
				const requested = r.relation("chainOrderedChainScope", {
					root: ChainScope.fields.root,
					scope: ChainScope.fields.scope
				})
				const { root, scope } = g.v(requested, "requested")
				return r
					.match(requested, { root, scope })
					.where(r.not(ChainRoot, { root }))
					.find({ root, scope })
			})
		)
		.insert(
			ChainOrderedInput,
			g.query(chainGraph).rule((r) => {
				const requested = r.relation("chainOrderedChainOrderedInput", {
					root: ChainOrderedInput.fields.root,
					scope: ChainOrderedInput.fields.scope,
					feed: ChainOrderedInput.fields.feed,
					pages: ChainOrderedInput.fields.pages
				})
				const { root, scope, feed, pages } = g.v(requested, "requested")
				return r
					.match(requested, { root, scope, feed, pages })
					.where(r.not(ChainRoot, { root }))
					.find({ root, scope, feed, pages })
			})
		)
		.insert(
			ChainRequestedWith,
			g
				.query(chainGraph)
				.rule((r) => {
					const requested = r.relation("chainOrderedChainRequestedWith", {
						root: ChainRequestedWith.fields.root,
						fingerprint: ChainRequestedWith.fields.fingerprint,
						input: ChainRequestedWith.fields.input
					})
					const { root, fingerprint, input } = g.v(requested, "requested")
					return r
						.match(requested, { root, fingerprint, input })
						.where(r.not(ChainRoot, { root }))
						.find({ root, fingerprint, input })
				})
				.rule((r) => {
					const requested = r.relation("chainOrderedChainRequestedWith", {
						root: ChainRequestedWith.fields.root,
						fingerprint: ChainRequestedWith.fields.fingerprint,
						input: ChainRequestedWith.fields.input
					})
					const { root, fingerprint, input } = g.v(requested, "requested")
					const { input: held } = g.v(ChainRequestedWith, "held")
					return r
						.match(requested, { root, fingerprint, input })
						.match(ChainRequestedWith, { root, fingerprint, input: held })
						.find({ root, fingerprint, input })
				})
		)
		.insert(
			ChainRoot,
			g.query(chainGraph).rule((r) => {
				const requested = r.relation("chainOrderedChainScope", {
					root: ChainScope.fields.root,
					scope: ChainScope.fields.scope
				})
				const { root, scope } = g.v(requested, "requested")
				return r
					.match(requested, { root, scope })
					.where(
						g.Logic.eq(scope, root),
						g.Logic.eq(root, g.param("chainOrderedScope", ChainRoot.fields.root)),
						r.not(ChainRoot, { root })
					)
					.find({
						root,
						kind: ChainRootKind.handle("Ordered"),
						key: g.param("chainOrderedKey", ChainRoot.fields.key),
						at: g.param("denNow", ChainRoot.fields.at)
					})
			})
		)
})

/** What each of the flow's requests inserts, by its root: a role whose write composes a request inserts these beside its write's own, and none of den's step commits; its writes record, spread beside the role's own, names each relation once. */
export const chainRequestWrites = Object.freeze({
	Ordered: {
		ChainScope: "insert",
		ChainOrderedInput: "insert",
		ChainRequestedWith: "insert",
		ChainRoot: "insert"
	} as const
})
