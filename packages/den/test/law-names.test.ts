import * as gCompile from "@bjornpagen/grizzle/compile"
import { exhaust } from "@bjornpagen/testing/explore"
import { requiredInSpace } from "@bjornpagen/testing/features"
import { element } from "@bjornpagen/testing/gen"
import { searched } from "@bjornpagen/testing/vitest"
import { testWorkers } from "@bjornpagen/testing/workers"
import { assert, it } from "@effect/vitest"
import { Array as Arr, Effect, Formatter, Schema } from "effect"
import { App } from "#integration/slice/app.ts"
import {
	assign,
	chain,
	clock,
	fan,
	retry,
	review,
	sync,
	writeback
} from "#integration/slice/flows.ts"
import { type Flow, flows } from "#integration/slice/generated/roster.ts"
import { type Lowered, lower } from "#lower/fragment.ts"
import { claimLaws } from "#lower/names.ts"
import { caseHangMillis } from "#test/support/suites.ts"

/**
 * A flow's binding reads a refusal by the names its fragment declares for the laws it means (runtime/bind.ts
 * refusedOf, each name typed as one the app's schema declares): a turn's lost race (Ledger `lost`) by the keys of a
 * flow's Result, Held, Retry, Fenced, Admitted and Step and by a claim's two containments (lower/fragment.ts Lowered
 * `lost`), a claim's taken seat by the live holds' key, and a seat's or a pause's lost turn by the keys of
 * `<P>Exclusive` and `<P>Paused`. Each name names exactly the law it means, on the schema the slice lists every flow on.
 *
 * Oracle (specification): grizzle's lawsOf over the slice's App: a singleton relation's name names its primary key
 * alone, wherever the relation stands, and nothing where it does not; `<P>Live` names the live holds' key alone; each
 * claim law names exactly one containment from `<P>Claim`. Mutants it kills: a singleton printed without its key's
 * entry (lower/print.ts keyEntry derived), the seat level's key printed without its entry, either claim law lowered
 * with grizzle's derived entry (lower/fragment.ts declaredEntry), and a runtime name spelled apart from the fragment's.
 */

/** What a name the runtime reads means: a relation's primary key, the live holds' key, or a claim's containment. */
const Meant = Schema.Literals(["primaryKey", "liveKey", "claim"])
type Meant = typeof Meant.Type

/** One name the runtime reads, with what it means. */
interface Read {
	readonly name: string
	readonly meant: Meant
}

/** Every flow of the slice's roster, lowered. */
const lowered: { readonly [F in Flow]: Lowered } = {
	Chain: lower(chain),
	Fan: lower(fan),
	Sync: lower(sync),
	Retry: lower(retry),
	Assign: lower(assign),
	Review: lower(review),
	Writeback: lower(writeback),
	Clock: lower(clock)
}

/** Every name the runtime reads a refusal of the flow `flow` by, with what each means. */
const readsOf = (flow: Flow): ReadonlyArray<Read> => {
	const claims = Arr.map(claimLaws, (law) => `${flow}${law}`)
	return [
		...Arr.map(lowered[flow].lost, (name): Read => ({
			name,
			meant: Arr.contains(claims, name) ? "claim" : "primaryKey"
		})),
		{ name: `${flow}Exclusive`, meant: "primaryKey" },
		{ name: `${flow}Paused`, meant: "primaryKey" },
		{ name: `${flow}Live`, meant: "liveKey" }
	]
}

const laws = gCompile.lawsOf(App)

/** The ids of the laws of `flow` whose own statement is what `read` means. */
const meantIds = (flow: Flow, read: Read): ReadonlyArray<string> =>
	Arr.map(
		Arr.filter(laws, ({ law }) => {
			switch (read.meant) {
				case "primaryKey":
					return law.kind === "primaryKey" && law.relation === read.name
				case "liveKey":
					return law.kind === "key" && law.side.relation === read.name
				case "claim":
					return law.kind === "contained" && law.from.relation === `${flow}Claim`
			}
		}),
		({ id }) => String(id)
	)

/** The ids of the laws whose declared entry is named `name`. */
const namedIds = (name: string): ReadonlyArray<string> =>
	Arr.map(
		Arr.filter(laws, ({ law }) => law.entry.kind === "declared" && law.entry.name === name),
		({ id }) => String(id)
	)

it.effect("names, for every refusal den's runtime reads, exactly the law it means", (ctx) =>
	searched(
		ctx,
		exhaust(
			{
				suite: "law names",
				generator: element(Meant.literals),
				literal: Formatter.format,
				coverage: requiredInSpace<Meant>(Meant.literals),
				caseHang: caseHangMillis,
				box: "every name the runtime reads a refusal by meaning each kind of law, of every flow of the slice's roster",
				oracle: {
					kind: "specification",
					name: "a name den reads a refusal by names exactly the law it means"
				},
				concurrency: testWorkers
			},
			(meaning, c) =>
				Effect.sync(() => {
					c.note(meaning)
					const reads = Arr.flatMap(flows, (flow) =>
						Arr.map(
							Arr.filter(readsOf(flow), (read) => read.meant === meaning),
							(read) => ({ flow, read })
						)
					)
					assert.isTrue(Arr.isReadonlyArrayNonEmpty(reads))
					Arr.forEach(reads, ({ flow, read }) => {
						const named = namedIds(read.name)
						const meant = meantIds(flow, read)
						switch (read.meant) {
							case "primaryKey":
							case "liveKey":
								assert.deepStrictEqual(named, meant, read.name)
								break
							case "claim":
								assert.strictEqual(named.length, 1, read.name)
								assert.isTrue(
									Arr.every(named, (id) => Arr.contains(meant, id)),
									read.name
								)
						}
					})
				})
		)
	)
)
