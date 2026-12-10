import { DenDeployment, DenEnvironment, DenInstant, Text } from "@bjornpagen/den/lower/keys"
/** The fragment den lowered the flow Chain to; `den generate` writes it, and nothing edits it. */
import * as g from "@bjornpagen/grizzle"
import { Array as Arr } from "effect"
import type { Flow } from "#integration/slice/generated/roster.ts"
import { PageReads } from "#integration/slice/reads.ts"

/** The flow's name, one of its app's roster: a fragment of a flow the roster omits fails to compile. */
export const chainRostered = "Chain" satisfies Flow

const seqKey = Symbol("Seq")
const Seq = g.domain(seqKey, "Seq", g.int8)
/** The mint of Seq's host type, which the flow's binding writes a value of the brand Seq by. */
export const seqMint = g.mintOf(seqKey)

export const ChainKind = g.closed.unordered("ChainKind", [
	"Page",
	"ChainRunFinish",
	"OrderedFinish"
])
export const ChainRootKind = g.closed.unordered("ChainRootKind", ["ChainRun", "Ordered"])
export const ChainOutcome = g.closed.unordered("ChainOutcome", ["done", "failed"])
export const ChainRetryWhy = g.closed.unordered("ChainRetryWhy", ["spent", "transient", "later"])
export const ChainPausable = g.closed.unordered("ChainPausable", ["ChainRun", "Ordered"])
export const ChainPageInputFeed = g
	.derivedName({ stem: "Chain", path: ["PageInputFeed"] })
	.unordered("ChainPageInputFeed", ["news", "sport"])
export const ChainPageInputFrom = g
	.derivedName({ stem: "Chain", path: ["PageInputFrom"] })
	.unordered("ChainPageInputFrom", ["Start", "After"])
export const ChainChainRunInputFeed = g
	.derivedName({ stem: "Chain", path: ["ChainRunInputFeed"] })
	.unordered("ChainChainRunInputFeed", ["news", "sport"])
export const ChainOrderedInputFeed = g
	.derivedName({ stem: "Chain", path: ["OrderedInputFeed"] })
	.unordered("ChainOrderedInputFeed", ["news", "sport"])
export const ChainPageOutputNext = g
	.derivedName({ stem: "Chain", path: ["PageOutputNext"] })
	.unordered("ChainPageOutputNext", ["Last", "Next"])

export const ChainScope = g.law(
	{ name: "ChainScope", source: "den lower/fragment.ts" },
	g.relation("ChainScope", { root: g.sha256, scope: g.sha256 }, ["root", "scope"])
)
export const ChainRoot = g.law(
	{ name: "ChainRoot", source: "den lower/fragment.ts" },
	g.relation(
		"ChainRoot",
		{ root: g.sha256, kind: g.closedId(ChainRootKind), key: Text, at: DenInstant },
		["root"]
	)
)
export const ChainRequestedWith = g.law(
	{ name: "ChainRequestedWith", source: "den lower/fragment.ts" },
	g.relation("ChainRequestedWith", { root: g.sha256, fingerprint: g.sha256, input: g.sha256 }, [
		"root"
	])
)
export const ChainAdmitted = g.law(
	{ name: "ChainAdmitted", source: "den lower/fragment.ts" },
	g.relation("ChainAdmitted", { root: g.sha256, scope: g.sha256 }, ["root", "scope"])
)
export const ChainSkipped = g.law(
	{ name: "ChainSkipped", source: "den lower/fragment.ts" },
	g.relation("ChainSkipped", { root: g.sha256, scope: g.sha256, by: g.sha256 }, ["root", "scope"])
)
export const ChainStep = g.law(
	{ name: "ChainStep", source: "den lower/fragment.ts" },
	g.relation(
		"ChainStep",
		{
			root: g.sha256,
			step: g.sha256,
			kind: g.closedId(ChainKind),
			scope: g.sha256,
			due: DenInstant
		},
		["root", "step"]
	)
)
export const ChainStartStep = g.law(
	{ name: "ChainStartStep", source: "den lower/fragment.ts" },
	g.relation(
		"ChainStartStep",
		{ root: g.sha256, scope: g.sha256, ordinal: g.natural, step: g.sha256 },
		["root", "scope", "ordinal"]
	)
)
export const ChainFinish = g.law(
	{ name: "ChainFinish", source: "den lower/fragment.ts" },
	g.relation("ChainFinish", { root: g.sha256, scope: g.sha256, step: g.sha256 }, ["root", "scope"])
)
export const ChainClaim = g.law(
	{ name: "ChainClaim", source: "den lower/fragment.ts" },
	g.relation(
		"ChainClaim",
		{ root: g.sha256, step: g.sha256, attempt: g.place, until: DenInstant },
		["root", "step", "attempt"]
	)
)
export const ChainEnded = g.law(
	{ name: "ChainEnded", source: "den lower/fragment.ts" },
	g.relation("ChainEnded", { root: g.sha256, step: g.sha256, attempt: g.natural }, [
		"root",
		"step",
		"attempt"
	])
)
export const ChainRetry = g.law(
	{ name: "ChainRetry", source: "den lower/fragment.ts" },
	g.relation(
		"ChainRetry",
		{
			root: g.sha256,
			step: g.sha256,
			attempt: g.natural,
			at: DenInstant,
			why: g.closedId(ChainRetryWhy)
		},
		["root", "step", "attempt"]
	)
)
export const ChainFenced = g.law(
	{ name: "ChainFenced", source: "den lower/fragment.ts" },
	g.relation("ChainFenced", { root: g.sha256, step: g.sha256, attempt: g.natural }, [
		"root",
		"step",
		"attempt"
	])
)
export const ChainResult = g.law(
	{ name: "ChainResult", source: "den lower/fragment.ts" },
	g.relation("ChainResult", { root: g.sha256, step: g.sha256, outcome: g.closedId(ChainOutcome) }, [
		"root",
		"step"
	])
)
export const ChainDone = g.law(
	{ name: "ChainDone", source: "den lower/fragment.ts" },
	g.relation("ChainDone", { root: g.sha256, step: g.sha256 }, ["root", "step"])
)
export const ChainFailed = g.law(
	{ name: "ChainFailed", source: "den lower/fragment.ts" },
	g.relation("ChainFailed", { root: g.sha256, step: g.sha256 }, ["root", "step"])
)
export const ChainHeld = g.law(
	{ name: "ChainHeld", source: "den lower/fragment.ts" },
	g.relation("ChainHeld", { root: g.sha256, step: g.sha256, attempt: g.natural }, ["root", "step"])
)
export const ChainRefusal = g.law(
	{ name: "ChainRefusal", source: "den lower/fragment.ts" },
	g.relation("ChainRefusal", { root: g.sha256, step: g.sha256, law: Text }, ["root", "step"])
)
export const ChainExhausted = g.law(
	{ name: "ChainExhausted", source: "den lower/fragment.ts" },
	g.relation("ChainExhausted", { root: g.sha256, step: g.sha256 }, ["root", "step"])
)
export const ChainPageInput = g.derivedName({ stem: "Chain", path: ["PageInput"] }).relation(
	"ChainPageInput",
	{
		root: g.sha256,
		step: g.sha256,
		feed: g.closedId(ChainPageInputFeed),
		seq: Seq,
		pages: g.int8,
		from: g.closedId(ChainPageInputFrom)
	},
	["root", "step"]
)
export const ChainPageInputFromStart = g
	.derivedName({ stem: "Chain", path: ["PageInputFromStart"] })
	.relation("ChainPageInputFromStart", { root: g.sha256, step: g.sha256 }, ["root", "step"])
export const ChainPageInputFromAfter = g
	.derivedName({ stem: "Chain", path: ["PageInputFromAfter"] })
	.relation("ChainPageInputFromAfter", { root: g.sha256, step: g.sha256, cursor: Text }, [
		"root",
		"step"
	])
export const ChainChainRunInput = g
	.derivedName({ stem: "Chain", path: ["ChainRunInput"] })
	.relation(
		"ChainChainRunInput",
		{ root: g.sha256, scope: g.sha256, feed: g.closedId(ChainChainRunInputFeed), pages: g.int8 },
		["root", "scope"]
	)
export const ChainOrderedInput = g
	.derivedName({ stem: "Chain", path: ["OrderedInput"] })
	.relation(
		"ChainOrderedInput",
		{ root: g.sha256, scope: g.sha256, feed: g.closedId(ChainOrderedInputFeed), pages: g.int8 },
		["root", "scope"]
	)
export const ChainPageOutput = g.derivedName({ stem: "Chain", path: ["PageOutput"] }).relation(
	"ChainPageOutput",
	{
		root: g.sha256,
		step: g.sha256,
		seq: Seq,
		items: g.int8,
		earlier: g.int8,
		next: g.closedId(ChainPageOutputNext)
	},
	["root", "step"]
)
export const ChainPageOutputNextLast = g
	.derivedName({ stem: "Chain", path: ["PageOutputNextLast"] })
	.relation("ChainPageOutputNextLast", { root: g.sha256, step: g.sha256 }, ["root", "step"])
export const ChainPageOutputNextNext = g
	.derivedName({ stem: "Chain", path: ["PageOutputNextNext"] })
	.relation("ChainPageOutputNextNext", { root: g.sha256, step: g.sha256, cursor: Text }, [
		"root",
		"step"
	])
export const ChainChainRunFinishOutput = g
	.derivedName({ stem: "Chain", path: ["ChainRunFinishOutput"] })
	.relation("ChainChainRunFinishOutput", { root: g.sha256, step: g.sha256 }, ["root", "step"])
export const ChainOrderedFinishOutput = g
	.derivedName({ stem: "Chain", path: ["OrderedFinishOutput"] })
	.relation("ChainOrderedFinishOutput", { root: g.sha256, step: g.sha256 }, ["root", "step"])
export const ChainNext = g
	.derivedName({ stem: "Chain", path: ["Next"] })
	.relation("ChainNext", { root: g.sha256, from: g.sha256, ordinal: g.natural, to: g.sha256 }, [
		"root",
		"from",
		"ordinal"
	])
export const ChainPageReadWeights = g
	.derivedName({ stem: "Chain", path: ["PageReadWeights"] })
	.relation(
		"ChainPageReadWeights",
		{ root: g.sha256, step: g.sha256, ordinal: g.natural, digest: g.sha256 },
		["root", "step", "ordinal"]
	)
export const ChainPageReadEarlier = g
	.derivedName({ stem: "Chain", path: ["PageReadEarlier"] })
	.relation(
		"ChainPageReadEarlier",
		{ root: g.sha256, step: g.sha256, ordinal: g.natural, digest: g.sha256 },
		["root", "step", "ordinal"]
	)
export const ChainPageReadTree = g
	.derivedName({ stem: "Chain", path: ["PageReadTree"] })
	.relation(
		"ChainPageReadTree",
		{ root: g.sha256, step: g.sha256, ordinal: g.natural, digest: g.sha256 },
		["root", "step", "ordinal"]
	)
export const ChainPaused = g.law(
	{ name: "ChainPaused", source: "den lower/fragment.ts" },
	g.relation("ChainPaused", { target: g.closedId(ChainPausable), turn: g.natural }, [
		"target",
		"turn"
	])
)
export const ChainResumed = g.law(
	{ name: "ChainResumed", source: "den lower/fragment.ts" },
	g.relation("ChainResumed", { target: g.closedId(ChainPausable), turn: g.natural }, [
		"target",
		"turn"
	])
)
export const ChainServed = g.law(
	{ name: "ChainServed", source: "den lower/fragment.ts" },
	g.relation(
		"ChainServed",
		{ environment: DenEnvironment, at: DenInstant, deployment: DenDeployment },
		["environment", "at"]
	)
)

/** The records of the rows step Page's read `weights` found, grizzle's of its query: each column the query's own field, each attachment a relation under its owner, its name grizzle's, keyed by a row's digest alone, so every root that found a row shares it. */
export const ChainPageReadWeightsRecords = g.records(
	"ChainPageReadWeights",
	PageReads.named.weights,
	{ digest: g.sha256 },
	["digest"]
)
export const ChainPageReadWeightsRow = ChainPageReadWeightsRecords.row

/** The records of the rows step Page's read `earlier` found, grizzle's of its query: each column the query's own field, each attachment a relation under its owner, its name grizzle's, keyed by a row's digest alone, so every root that found a row shares it. */
export const ChainPageReadEarlierRecords = g.records(
	"ChainPageReadEarlier",
	PageReads.named.earlier,
	{ digest: g.sha256 },
	["digest"]
)
export const ChainPageReadEarlierRow = ChainPageReadEarlierRecords.row

/** The records of the rows step Page's read `tree` found, grizzle's of its query: each column the query's own field, each attachment a relation under its owner, its name grizzle's, keyed by a row's digest alone, so every root that found a row shares it. */
export const ChainPageReadTreeRecords = g.records(
	"ChainPageReadTree",
	PageReads.named.tree,
	{ digest: g.sha256 },
	["digest"]
)
export const ChainPageReadTreeRow = ChainPageReadTreeRecords.row

/** The flow's graph: its rosters, its graph relations and their laws, which den's role and its app role `loader` hold whole. */
export const chainGraph = g.fragment(
	[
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
		...ChainPageReadWeightsRecords.relations,
		...ChainPageReadEarlierRecords.relations,
		...ChainPageReadTreeRecords.relations
	],
	[
		g.unit("DenRoot", { root: g.sha256 }),
		g.key(g.on(ChainScope, "scope")),
		g.key(g.on(ChainStep, "step")),
		g.contained(g.on(ChainAdmitted, "root", "scope"), g.on(ChainScope, "root", "scope")),
		g.contained(g.on(ChainSkipped, "scope"), g.on(ChainRoot, "root")),
		g.contained(g.on(ChainSkipped, "by"), g.on(ChainRoot, "root")),
		g.contained(g.on(ChainRequestedWith, "root"), g.on(ChainRoot, "root")),
		g.contained(g.on(ChainStep, "root", "scope"), g.on(ChainAdmitted, "root", "scope")),
		g.contained(g.on(ChainStartStep, "root", "scope"), g.on(ChainAdmitted, "root", "scope")),
		g.contained(g.on(ChainStartStep, "root", "step"), g.on(ChainStep, "root", "step")),
		g.key(g.on(ChainStartStep, "root", "step")),
		g.contained(g.on(ChainFinish, "root", "scope"), g.on(ChainAdmitted, "root", "scope")),
		g.contained(g.on(ChainFinish, "root", "step"), g.on(ChainStep, "root", "step")),
		g.key(g.on(ChainFinish, "root", "step")),
		g.law(
			{ name: "ChainClaimOfStep", source: "den lower/fragment.ts" },
			g.contained(g.on(ChainClaim, "root", "step"), g.on(ChainStep, "root", "step"))
		),
		g.contained(
			g.on(ChainEnded, "root", "step", "attempt"),
			g.on(ChainClaim, "root", "step", "attempt")
		),
		g.law(
			{ name: "ChainClaimAfterEnd", source: "den lower/fragment.ts" },
			g.contained(
				g.on(
					g.select(ChainClaim, (row) => row.ge(row.attempt, 1n)),
					"root",
					"step",
					g.pred("attempt")
				),
				g.on(ChainEnded, "root", "step", "attempt")
			)
		),
		g.contained(
			g.on(ChainRetry, "root", "step", "attempt"),
			g.on(ChainEnded, "root", "step", "attempt")
		),
		g.contained(
			g.on(ChainFenced, "root", "step", "attempt"),
			g.on(ChainEnded, "root", "step", "attempt")
		),
		g.contained(g.on(ChainResult, "root", "step"), g.on(ChainStep, "root", "step")),
		g.contained(
			g.on(ChainHeld, "root", "step", "attempt"),
			g.on(ChainClaim, "root", "step", "attempt")
		),
		g.contained(g.on(ChainHeld, "root", "step"), g.on(ChainResult, "root", "step")),
		g.contained(
			g.on(ChainDone, "root", "step"),
			g.on(
				g.select(ChainResult, (row) => row.eq(row.outcome, "done")),
				"root",
				"step"
			)
		),
		g.contained(
			g.on(ChainFailed, "root", "step"),
			g.on(
				g.select(ChainResult, (row) => row.eq(row.outcome, "failed")),
				"root",
				"step"
			)
		),
		g.contained(g.on(ChainRefusal, "root", "step"), g.on(ChainFailed, "root", "step")),
		g.contained(g.on(ChainExhausted, "root", "step"), g.on(ChainFailed, "root", "step")),
		g.contained(
			g.on(
				g.select(ChainRoot, (row) => row.eq(row.kind, "ChainRun")),
				"root"
			),
			g.on(ChainRequestedWith, "root")
		),
		g.contained(
			g.on(
				g.select(ChainRoot, (row) => row.eq(row.kind, "Ordered")),
				"root"
			),
			g.on(ChainRequestedWith, "root")
		),
		g.contained(
			g.on(ChainPageInput, "root", "step"),
			g.on(
				g.select(ChainStep, (row) => row.eq(row.kind, "Page")),
				"root",
				"step"
			)
		),
		g.contained(
			g.on(ChainPageInputFromStart, "root", "step"),
			g.on(
				g.select(ChainPageInput, (row) => row.eq(row.from, "Start")),
				"root",
				"step"
			)
		),
		g.contained(
			g.on(
				g.select(ChainPageInput, (row) => row.eq(row.from, "Start")),
				"root",
				"step"
			),
			g.on(ChainPageInputFromStart, "root", "step")
		),
		g.contained(
			g.on(ChainPageInputFromAfter, "root", "step"),
			g.on(
				g.select(ChainPageInput, (row) => row.eq(row.from, "After")),
				"root",
				"step"
			)
		),
		g.contained(
			g.on(
				g.select(ChainPageInput, (row) => row.eq(row.from, "After")),
				"root",
				"step"
			),
			g.on(ChainPageInputFromAfter, "root", "step")
		),
		g.contained(
			g.on(ChainChainRunInput, "scope"),
			g.on(
				g.select(ChainRoot, (row) => row.eq(row.kind, "ChainRun")),
				"root"
			)
		),
		g.contained(
			g.on(ChainOrderedInput, "scope"),
			g.on(
				g.select(ChainRoot, (row) => row.eq(row.kind, "Ordered")),
				"root"
			)
		),
		g.contained(g.on(ChainPageOutput, "root", "step"), g.on(ChainPageInput, "root", "step")),
		g.contained(g.on(ChainPageOutput, "root", "step"), g.on(ChainDone, "root", "step")),
		g.contained(
			g.on(ChainPageOutputNextLast, "root", "step"),
			g.on(
				g.select(ChainPageOutput, (row) => row.eq(row.next, "Last")),
				"root",
				"step"
			)
		),
		g.contained(
			g.on(
				g.select(ChainPageOutput, (row) => row.eq(row.next, "Last")),
				"root",
				"step"
			),
			g.on(ChainPageOutputNextLast, "root", "step")
		),
		g.contained(
			g.on(ChainPageOutputNextNext, "root", "step"),
			g.on(
				g.select(ChainPageOutput, (row) => row.eq(row.next, "Next")),
				"root",
				"step"
			)
		),
		g.contained(
			g.on(
				g.select(ChainPageOutput, (row) => row.eq(row.next, "Next")),
				"root",
				"step"
			),
			g.on(ChainPageOutputNextNext, "root", "step")
		),
		g.contained(g.on(ChainChainRunFinishOutput, "root", "step"), g.on(ChainDone, "root", "step")),
		g.contained(g.on(ChainOrderedFinishOutput, "root", "step"), g.on(ChainDone, "root", "step")),
		g.contained(g.on(ChainNext, "root", "from"), g.on(ChainPageOutput, "root", "step")),
		g.contained(g.on(ChainNext, "root", "to"), g.on(ChainPageInput, "root", "step")),
		g.key(g.on(ChainNext, "root", "to")),
		g.contained(g.on(ChainPageReadWeights, "root", "step"), g.on(ChainResult, "root", "step")),
		g.contained(g.on(ChainPageReadWeights, "digest"), g.on(ChainPageReadWeightsRow, "digest")),
		g.contained(g.on(ChainPageReadEarlier, "root", "step"), g.on(ChainResult, "root", "step")),
		g.contained(g.on(ChainPageReadEarlier, "digest"), g.on(ChainPageReadEarlierRow, "digest")),
		g.contained(g.on(ChainPageReadTree, "root", "step"), g.on(ChainResult, "root", "step")),
		g.contained(g.on(ChainPageReadTree, "digest"), g.on(ChainPageReadTreeRow, "digest")),
		g.contained(g.on(ChainScope, "root"), g.on(ChainRoot, "root")),
		g.mutable(ChainScope),
		g.mutable(ChainAdmitted),
		g.contained(g.on(ChainSkipped, "root", "scope"), g.on(ChainScope, "root", "scope")),
		g.mutable(ChainSkipped),
		g.contained(g.on(ChainStep, "root", "scope"), g.on(ChainScope, "root", "scope")),
		g.mutable(ChainStep),
		g.contained(g.on(ChainStartStep, "root", "scope"), g.on(ChainScope, "root", "scope")),
		g.mutable(ChainStartStep),
		g.contained(g.on(ChainFinish, "root", "scope"), g.on(ChainScope, "root", "scope")),
		g.mutable(ChainFinish),
		g.mutable(ChainClaim),
		g.contained(g.on(ChainEnded, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainEnded),
		g.contained(g.on(ChainRetry, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainRetry),
		g.contained(g.on(ChainFenced, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainFenced),
		g.mutable(ChainResult),
		g.contained(g.on(ChainDone, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainDone),
		g.contained(g.on(ChainFailed, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainFailed),
		g.contained(g.on(ChainHeld, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainHeld),
		g.contained(g.on(ChainRefusal, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainRefusal),
		g.contained(g.on(ChainExhausted, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainExhausted),
		g.contained(g.on(ChainPageInput, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageInput),
		g.contained(g.on(ChainPageInputFromStart, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageInputFromStart),
		g.contained(g.on(ChainPageInputFromAfter, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageInputFromAfter),
		g.contained(g.on(ChainChainRunInput, "root", "scope"), g.on(ChainScope, "root", "scope")),
		g.mutable(ChainChainRunInput),
		g.contained(g.on(ChainOrderedInput, "root", "scope"), g.on(ChainScope, "root", "scope")),
		g.mutable(ChainOrderedInput),
		g.contained(g.on(ChainPageOutput, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageOutput),
		g.contained(g.on(ChainPageOutputNextLast, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageOutputNextLast),
		g.contained(g.on(ChainPageOutputNextNext, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageOutputNextNext),
		g.contained(g.on(ChainChainRunFinishOutput, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainChainRunFinishOutput),
		g.contained(g.on(ChainOrderedFinishOutput, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainOrderedFinishOutput),
		g.contained(g.on(ChainNext, "root", "from"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainNext),
		g.contained(g.on(ChainPageReadWeights, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageReadWeights),
		g.contained(g.on(ChainPageReadEarlier, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageReadEarlier),
		g.contained(g.on(ChainPageReadTree, "root", "step"), g.on(ChainStep, "root", "step")),
		g.mutable(ChainPageReadTree),
		...ChainPageReadWeightsRecords.rules,
		...ChainPageReadEarlierRecords.rules,
		...ChainPageReadTreeRecords.rules
	]
)

/** The flow's coordination group: its rosters, its seat counts, and its chains of exclusivity seats and pauses, which den's coordinator role holds whole. */
export const chainCoordination = g.fragment(
	[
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
	],
	[
		g.contained(g.on(ChainResumed, "target", "turn"), g.on(ChainPaused, "target", "turn")),
		g.contained(g.on(ChainPaused, "target", g.pred("turn")), g.on(ChainResumed, "target", "turn")),
		g.unit("DenPromotion", { environment: DenEnvironment })
	]
)

/** The den relations the flow's app role `loader` inserts into: each step's commit's, and each app root's request's. */
export const chainWriter = {
	ChainResult: "insert",
	ChainDone: "insert",
	ChainHeld: "insert",
	ChainPageOutput: "insert",
	ChainPageOutputNextLast: "insert",
	ChainPageOutputNextNext: "insert",
	ChainChainRunFinishOutput: "insert",
	ChainOrderedFinishOutput: "insert",
	ChainPageReadWeights: "insert",
	ChainPageReadEarlier: "insert",
	ChainPageReadTree: "insert",
	ChainStep: "insert",
	ChainScope: "insert",
	ChainAdmitted: "insert",
	ChainFinish: "insert",
	ChainStartStep: "insert",
	ChainPageInput: "insert",
	ChainPageInputFromStart: "insert",
	ChainPageInputFromAfter: "insert",
	ChainNext: "insert",
	ChainOrderedInput: "insert",
	ChainRequestedWith: "insert",
	ChainRoot: "insert",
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
} as const
