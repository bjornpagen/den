import { invocationBudgetMillis } from "@bjornpagen/den/runtime/turn"
import * as g from "@bjornpagen/grizzle"
import {
	appWorkload,
	Auditor,
	auditWorkload,
	Editor,
	editWorkload
} from "#integration/slice/app-programs.ts"
import { App } from "#integration/slice/app.ts"
import {
	AssignCoordinator,
	AssignDen,
	AssignRetirer,
	assignCommits,
	assignCoordinatorWorkload,
	assignDenWorkload,
	assignRetirerWorkload
} from "#integration/slice/generated/assign.programs.ts"
import {
	ChainDen,
	ChainCoordinator,
	ChainRetirer,
	chainCommits,
	chainDenWorkload,
	chainCoordinatorWorkload,
	chainRetirerWorkload
} from "#integration/slice/generated/chain.programs.ts"
import {
	ClockCoordinator,
	ClockDen,
	ClockRetirer,
	clockCommits,
	clockCoordinatorWorkload,
	clockDenWorkload,
	clockRetirerWorkload
} from "#integration/slice/generated/clock.programs.ts"
import {
	FanDen,
	FanCoordinator,
	FanRetirer,
	fanCommits,
	fanDenWorkload,
	fanCoordinatorWorkload,
	fanRetirerWorkload
} from "#integration/slice/generated/fan.programs.ts"
import {
	RetryDen,
	RetryCoordinator,
	RetryRetirer,
	retryCommits,
	retryDenWorkload,
	retryCoordinatorWorkload,
	retryRetirerWorkload
} from "#integration/slice/generated/retry.programs.ts"
import {
	ReviewCoordinator,
	ReviewDen,
	ReviewRetirer,
	reviewCommits,
	reviewCoordinatorWorkload,
	reviewDenWorkload,
	reviewRetirerWorkload
} from "#integration/slice/generated/review.programs.ts"
import {
	SyncDen,
	SyncCoordinator,
	SyncRetirer,
	syncCommits,
	syncDenWorkload,
	syncCoordinatorWorkload,
	syncRetirerWorkload
} from "#integration/slice/generated/sync.programs.ts"
import {
	WritebackCoordinator,
	WritebackDen,
	WritebackRetirer,
	writebackCommits,
	writebackCoordinatorWorkload,
	writebackDenWorkload,
	writebackRetirerWorkload
} from "#integration/slice/generated/writeback.programs.ts"
import { Loader } from "#integration/slice/roles.ts"

/**
 * The most sessions PostgreSQL admits of each of the slice's logins at once (its `CONNECTION LIMIT`): the slice is
 * served by one process at a time, whose pool keeps at most this many sessions of a login.
 *
 * @limitKind provisional
 * @owner den's integration slice (packages/den/integration/slice/logins.ts)
 * @unit sessions
 * @scope each of the slice's logins, across every process serving an installation of it
 * @guards grizzle requires every login to state its connection limit, so the server's sessions are a sum known before
 *   it deploys
 * @measure serve the slice from its deployment's processes and make it their pools' `max` times the instances live or
 *   suspended within the server's keepalive window
 * @origin written with no evidence by lane DEN-R3 when grizzle made every login state its limit (2026-12-10)
 * @recorded 2026-12-10
 */
export const sliceLoginConnections = 2

/**
 * The most any one call of the slice's logins may take: every call of them is a call of one of den's invocations, den's
 * commits beside the app's writes among them, which lives no longer than its budget.
 */
export const sliceLoginSla = { millis: invocationBudgetMillis } as const

/** den's runtime login: each flow's den role, coordinator role and retiring role. */
export const Worker = g.login(
	App,
	"worker",
	[
		ChainDen,
		ChainCoordinator,
		ChainRetirer,
		FanDen,
		FanCoordinator,
		FanRetirer,
		SyncDen,
		SyncCoordinator,
		SyncRetirer,
		RetryDen,
		RetryCoordinator,
		RetryRetirer,
		AssignDen,
		AssignCoordinator,
		AssignRetirer,
		ReviewDen,
		ReviewCoordinator,
		ReviewRetirer,
		WritebackDen,
		WritebackCoordinator,
		WritebackRetirer,
		ClockDen,
		ClockCoordinator,
		ClockRetirer
	],
	{
		connections: sliceLoginConnections,
		sla: sliceLoginSla,
		workload: [
			chainDenWorkload,
			chainCoordinatorWorkload,
			chainRetirerWorkload,
			fanDenWorkload,
			fanCoordinatorWorkload,
			fanRetirerWorkload,
			syncDenWorkload,
			syncCoordinatorWorkload,
			syncRetirerWorkload,
			retryDenWorkload,
			retryCoordinatorWorkload,
			retryRetirerWorkload,
			assignDenWorkload,
			assignCoordinatorWorkload,
			assignRetirerWorkload,
			reviewDenWorkload,
			reviewCoordinatorWorkload,
			reviewRetirerWorkload,
			writebackDenWorkload,
			writebackCoordinatorWorkload,
			writebackRetirerWorkload,
			clockDenWorkload,
			clockCoordinatorWorkload,
			clockRetirerWorkload
		]
	}
)

/**
 * The app's login: its writer role, which den's commits run under beside the app's own writes, its auditor, and its
 * editor.
 */
export const AppLogin = g.login(App, "app", [Loader, Auditor, Editor], {
	connections: sliceLoginConnections,
	sla: sliceLoginSla,
	workload: [
		chainCommits,
		fanCommits,
		syncCommits,
		retryCommits,
		assignCommits,
		reviewCommits,
		writebackCommits,
		clockCommits,
		appWorkload,
		auditWorkload,
		editWorkload
	]
})
