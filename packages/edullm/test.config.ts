import { defineRunner, noMutation } from "@bjornpagen/testing/runner"
import { Layer } from "effect"

/**
 * The CPU a whole run of edullm's properties may spend beyond its workers' starts and readyings and its run needs'
 * opens (the toolchain's RunBudget `run`, the report's `run`): a run past it fails, naming what it spent, a regression to
 * find, never a number to raise.
 *
 * @limitKind measured
 * @owner edullm's runner config (test.config.ts)
 * @unit milliseconds of metered CPU
 * @scope one whole run of the package's properties (`toolchain-test run`), at its run's width
 * @evidence the run's report, ~/.cache/toolchain-test/runs/2803550385-3900203.json, a copy of it in
 *   ~/.cache/den/DENVARIANT-evidence/edullm-run.json: `pnpm test` of den's workspace, 13 properties, none cached
 * @observed 2026-11-28 01:33 to 01:38 UTC
 * @environment cassowary, Ubuntu 26.04 on arm64 in AWS, 64 cores and 247 GiB, shared (load average 290 to 320), Node
 *   26, toolchain 13a371cdaeeb, grizzle dcffb8552d8c
 * @workload every property of the package, run once on 8 workers
 * @result report.run 23,938.3 ms, 25,523 ms of the run's wall; none failed
 * @decision twice report.run, rounded up, as the toolchain's migration states (its README "a run's budget holds two
 *   parts")
 * @revalidate a property added or grown, a toolchain or grizzle repin, another machine
 */
const runBudgetMillis = 47_877

/**
 * The most modules one import of a property's module may load on a worker (the toolchain's RunBudget `modules`): an
 * import past it fails the run, naming its property, a module whose import closure grew to find. A count of the code,
 * the same at any load.
 *
 * @limitKind measured
 * @owner edullm's runner config (test.config.ts)
 * @unit modules, a test module's import on a worker: itself and every module it reaches but Node's builtins (the
 *   toolchain's runner/usage.ts PropertyUsage modules)
 * @scope each import of a test module on a worker of a `toolchain-test run` of the package
 * @evidence the run's `over its import budget` lines under `modules: 0`, ~/.cache/grizzle/S-RUNNER2-tmp/den-mods-edullm.log, and its
 *   report, ~/.cache/toolchain-test/runs/3512289311-413040.json
 * @observed 2026-12-09 14:30 UTC
 * @environment metis-box, Ubuntu 26.04 on AWS Graviton, 64 arm64 CPUs, 494 GiB; Node 26.13.1; toolchain 10c1f6c8,
 *   grizzle c3b60c87
 * @workload every property of the package, 13, run once, none failing
 * @result the most 327 (test/bronze.test.ts#createOnly), the least 308
 * @decision twice the most, as the toolchain's migration states (its docs/migrations.md "the import budget counts
 *   modules, never CPU")
 * @revalidate a test module whose imports grow, or a toolchain change to what its own modules import
 */
const importBudgetModules = 654

/**
 * edullm's runner config: the properties of its fakes and its pure pieces (test/), which need no database and no
 * network, so the runner provides them no service of the repository's.
 */
export default defineRunner({
	budget: { run: runBudgetMillis, modules: importBudgetModules },
	include: ["test/**/*.test.ts"],
	smallStack: [],
	conditions: [],
	environment: [],
	layer: Layer.empty,
	mutation: noMutation
})
