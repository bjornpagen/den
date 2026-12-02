import { array, type Gen, int } from "@bjornpagen/testing/gen"
import { type Chooser, optionAt, recording } from "@bjornpagen/testing/source"
import { Array as Arr, Option } from "effect"

/**
 * Where a fake draws its misbehaviour from: the decisions a case drew in its space (decisionsGen), made into a run's
 * draws as the run asks for them (natureOf), so a search can find, shrink and replay what the outside world did. A fake
 * draws only what the real system decides on its own (whether a page times out, which request the gateway throttles,
 * when an outside actor edits the roster) and takes everything else from its caller.
 */
export type Nature = Readonly<{ draw: <A>(generator: Gen<A>) => A }>

/**
 * The most decisions a case draws for its run's nature (natureOf): past them every draw is at its simplest, so a run
 * that outlasts them still runs, deterministically, its tail calm.
 *
 * @limitKind measured
 * @owner edullm's nature (packages/edullm/src/nature.ts)
 * @unit decisions of a run's nature: a fault's strike, a choice among options, a magnitude
 * @scope one run of one case of an edullm property, every fake's draws and a drawn schedule's together
 * @evidence ~/.cache/den/DENREPIN-evidence/edullm-decisions-raw.log (a run's pid, its test file and each new largest
 *   count of its decisions) and edullm-measure-runs.log beside it (each run's report): every decision drawn fresh from
 *   a word stream seeded by the case's decisions, as natureOf drew them from the case's tape before toolchain c2115c4
 *   took `draw` from a property's case
 * @observed 2026-12-02 15:09 to 15:14 UTC
 * @environment cassowary, Ubuntu 26.04 on arm64 in AWS, 64 cores and 247 GiB, shared (load average 39 to 50), Node
 *   26, toolchain c2115c4cad86, grizzle ba3253b32728
 * @workload `toolchain-test run` in packages/edullm under TEST_SEED 101, 202, ... 606 and 1001 to 1024: 30 runs of its
 *   13 properties, 300 to 450 cases each, every one passed
 * @result largest 1,267 (flow-control.test.ts), 159 (alphatest.test.ts), 49 (replica.test.ts), 24 (enrollment.test.ts),
 *   23 (reports.test.ts), 18 (qti-sync.test.ts), 17 (bronze.test.ts)
 * @decision twice the largest
 * @revalidate a fake drawing more, a scenario or a schedule grown, a toolchain repin
 */
const runDecisions = 2_534

/**
 * The decisions a case draws in its space for its run's nature (natureOf), each a word taken into its decision's range
 * as the run makes it: fewer as the case shrinks, and smaller, so a shrunk run meets calmer weather.
 */
export const decisionsGen: Gen<ReadonlyArray<number>> = array(int(0, 2 ** 31 - 1), {
	min: 0,
	max: runDecisions
})

/**
 * A chooser that makes a run's decisions from those its case drew, each taken into its decision's range (a weighted
 * one's as a unit of its weights, so each option is met as often as its weight says; a recalled one at its least, as
 * every search but a replay takes it), every one past them at its simplest.
 */
const decisionsChooser = (decisions: ReadonlyArray<number>): Chooser => ({
	exhausted: () => false,
	draw: (lo, hi, at, spread) => {
		const decision = Option.getOrElse(Arr.get(decisions, at), () => 0)
		switch (spread.kind) {
			case "weighted":
				return lo + optionAt(spread, decision % spread.total)
			case "recalled":
				return lo
			case "leaning":
			case "uniform":
				return lo + (decision % (hi - lo + 1))
		}
	}
})

/**
 * The nature of one run, its draws made from the decisions its case drew in its space (decisionsGen): a run drawn
 * through it replays from its case's token and shrinks with its case.
 */
export const natureOf = (decisions: ReadonlyArray<number>): Nature =>
	recording(decisionsChooser(decisions)).source
