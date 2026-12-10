import * as g from "@bjornpagen/grizzle"
import {
	Assigned,
	BatchUnit,
	Built,
	Chimed,
	Concluded,
	Copied,
	Cursor,
	Delivered,
	Feed,
	Heard,
	Item,
	LearnerUnit,
	Order,
	Passage,
	PassageUnit,
	Reviewed,
	Seen,
	Settled,
	Summary,
	Tally,
	Want,
	Weight
} from "#integration/slice/relations.ts"

/**
 * The slice's stored app relations. Every relation is closed but a passage and a seen passage, which the editor
 * rewrites and takes back, each open inside its unit; a batch's wants and settled mark sit under its unit.
 */
const SliceFacts = g.schema(
	"Slice",
	[
		Feed,
		Item,
		Weight,
		Cursor,
		Order,
		Tally,
		Want,
		Settled,
		Copied,
		Built,
		Passage,
		Seen,
		Assigned,
		Concluded,
		Reviewed,
		Summary,
		Delivered,
		Heard,
		Chimed
	],
	[PassageUnit, g.mutable(Passage), LearnerUnit, g.mutable(Seen), BatchUnit]
)

/** Each hour a bell rang: every hour Chimed holds of it, a derived relation keyed by its hour and bell. */
export const Rung = g.derived(
	"Rung",
	g.query(SliceFacts).rule((r) => {
		const { hour, bell } = g.v(Chimed, "chimed")
		return r.match(Chimed, { hour, bell }).find({ hour, bell })
	})
)

/**
 * The slice's base, the level below den's fragments: its stored app relations and the derived ones over them, as every
 * level of metis's tower from qti-pie's Registry up holds derived relations beside its stored ones. It is what each
 * flow's steps read (`reads(SliceBase, ...)`) and what a derived root's input is read from (`derived(key, SliceBase,
 * read)`), so the records grizzle makes of a read's query stand on a level over the query's, as metis's essay grading
 * reads its delivery level. The app role `loader` holds every relation of it, so its workload serves the reads over it.
 */
export const SliceBase = g.schema.extend([SliceFacts], "SliceDerived", [Rung], [])
