import { promoteIf } from "@bjornpagen/den/runtime/turn"
import type { Ledgers } from "@bjornpagen/den/runtime/turn"
import { Host } from "@bjornpagen/den/transport"
import { Config, Context, Effect, Layer } from "effect"
import { HttpClient } from "effect/http"
import type { Route } from "#consumer.ts"

/**
 * How a deployment learns it is production: Vercel tells a running deployment nothing when the production alias moves
 * to it or away from it (no in-process signal; its `deployment.promoted` webhook goes to an outside URL, unordered, and
 * a rollback sends none), and it moves the domains before it points the crons at the new deployment, so a cron call is
 * no proof. The alias is the ground truth: the `whoami` route answers the deployment it runs on, and a promotion asks
 * the production alias's `whoami` which deployment answers there now (aliasServes), promoting only where it is this one.
 */

/** The production alias's origin: `https://` and Vercel's `VERCEL_PROJECT_PRODUCTION_URL`, its domain. */
export class ProductionAlias extends Context.Service<
	ProductionAlias,
	{ readonly origin: string }
>()("@bjornpagen/den-vercel/alias/ProductionAlias") {}

/** The production alias, read once from the environment Vercel gives every deployment of the project. */
export const productionAlias: Layer.Layer<ProductionAlias, Config.ConfigError> = Config.String(
	"VERCEL_PROJECT_PRODUCTION_URL"
).pipe(
	Config.map((domain) => ({
		origin: `https://${domain}`
	})),
	Layer.effect(ProductionAlias)
)

/**
 * The `whoami` route: answers the deployment it runs on (`Host`'s, Vercel's `VERCEL_DEPLOYMENT_ID`) as its body, never
 * cached, so the production alias's answer is the deployment the alias serves at the moment it is asked.
 */
export const whoami: Effect.Effect<Route, never, Host> = Effect.map(
	Host,
	(host) => () =>
		Promise.resolve(
			new Response(host.deployment, {
				status: 200,
				headers: { "content-type": "text/plain", "cache-control": "no-store" }
			})
		)
)

/**
 * Whether the production alias serves this deployment now: its `whoami` route at `path`, asked through the alias,
 * answers this deployment's id, whole. An answer that is not 200, any other id, and a request that failed are each a
 * no, logged where it failed: a promotion asked of a probe that cannot answer promotes nothing, and the next tick asks
 * again.
 */
export const aliasServes = (
	path: string
): Effect.Effect<boolean, never, Host | ProductionAlias | HttpClient.HttpClient> =>
	Effect.gen(function* () {
		const host = yield* Host
		const alias = yield* ProductionAlias
		const asked = yield* HttpClient.get(`${alias.origin}${path}`).pipe(
			Effect.flatMap((response) => (response.status === 200 ? response.text : Effect.succeed(""))),
			Effect.tapError((error) =>
				Effect.logWarning("the production alias's whoami could not be asked", {
					error: error.message
				})
			),
			Effect.orElseSucceed(() => "")
		)
		return asked === host.deployment
	})

/**
 * The census route's promotion: this deployment promoted to serve its environment in every flow where the production
 * alias serves it now (den's promoteIf over aliasServes), so an old deployment's late cron tick, which the alias has
 * left, promotes nothing, and a rollback's target, to which the alias moved back, promotes itself.
 */
export const promotedIfServing = <R, F extends string>(ledgers: Ledgers<R, F>, path: string) =>
	promoteIf(ledgers, aliasServes(path))
