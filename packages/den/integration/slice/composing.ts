import { denClock } from "@bjornpagen/den/algebra/kinds"
import { denInstantKey } from "@bjornpagen/den/lower/keys"
import * as g from "@bjornpagen/grizzle"
import { App } from "#integration/slice/app.ts"
import { chainRequests, chainRequestWrites } from "#integration/slice/generated/chain.programs.ts"
import { fanRequests, fanRequestWrites } from "#integration/slice/generated/fan.programs.ts"
import { sliceLoginConnections, sliceLoginSla } from "#integration/slice/logins.ts"
import { Order, Want } from "#integration/slice/relations.ts"

/**
 * What the composing role inserts: the sizes the app wants batches at and the orders it places, with every relation the
 * fan's Wanted request and the chain's Ordered request insert, as den's programs list them (`fanRequestWrites`,
 * `chainRequestWrites`).
 */
const composerInserts = {
	Want: "insert",
	...fanRequestWrites.Wanted,
	Order: "insert",
	...chainRequestWrites.Ordered
} as const

/**
 * Another role of the app's than the one the flows name as their writer: it holds the app's schema whole and inserts
 * `composerInserts`, so a derived app root's request composes into its writes, as metis's student role inserts what its
 * proctored submit requests.
 */
const Composer = g.role(App, "composer", g.wholeEntriesOf(App), {
	writes: composerInserts,
	contexts: [],
	scope: {}
})

/**
 * The composing role's programs: the app's want of a batch with the fan's Wanted request sequenced after it, so the
 * request's read finds the sizes it wants, and the app's order with the chain's Ordered request, a given root's,
 * beside it. A role's programs are its own, so a configuration of another role of the same name and lists takes them
 * over it.
 */
const composerPrograms = (composer: typeof Composer) =>
	g.workload(composer, {
		wantRun: g.clocked(
			g.ChangeSet.sequence(g.ChangeSet.empty(composer).insert(Want, []), fanRequests.Wanted),
			{ [denClock]: { unit: "millis", keys: [denInstantKey] } }
		),
		order: g.clocked(
			g.ChangeSet.union(g.ChangeSet.empty(composer).insert(Order, []), chainRequests.Ordered),
			{ [denClock]: { unit: "millis", keys: [denInstantKey] } }
		)
	})

/** The app's composing login: the composing role alone, running its programs. */
export const Composing = g.login(App, "composing", [Composer], {
	connections: sliceLoginConnections,
	sla: sliceLoginSla,
	workload: [composerPrograms(Composer)]
})
