import { caseHangMillis } from "@bjornpagen/den/test/support/suites"
import { DeploymentId, EnvironmentName, Host } from "@bjornpagen/den/transport"
import { drawn, explore } from "@bjornpagen/testing/explore"
import { required } from "@bjornpagen/testing/features"
import { characterOf, element, type Gen, string } from "@bjornpagen/testing/gen"
import { notesOnly } from "@bjornpagen/testing/sense"
import { boundedShrink } from "@bjornpagen/testing/shrink"
import { searched } from "@bjornpagen/testing/vitest"
import { assert, it } from "@effect/vitest"
import { Effect, Formatter } from "effect"
import { HttpClient, HttpClientError, HttpClientResponse } from "effect/http"
import { aliasServes, ProductionAlias, whoami } from "#alias.ts"

/**
 * A deployment learns it is production from the production alias alone: it asks the alias's `whoami` route, which
 * answers the deployment the alias serves, and it is production exactly when that answer is its own id, whole. An
 * answer that is not 200, another deployment's id, an id this one's is a prefix of, and a request that failed are each
 * a no. Mutant it kills: comparing the answer to the id by its prefix (`host.deployment.startsWith(asked)`), under which
 * a deployment whose id begins another's, or an empty answer, takes the alias for its own.
 *
 * Oracle (specification): Vercel's alias names one deployment, and `whoami` answers `VERCEL_DEPLOYMENT_ID` whole.
 */

/** Where the alias stands when it is asked: on this deployment, on another, or answering nothing it can read. */
type Stands = "this deployment" | "another deployment" | "a longer id" | "not 200" | "unreachable"

const STANDS: readonly [Stands, ...Array<Stands>] = [
	"this deployment",
	"another deployment",
	"a longer id",
	"not 200",
	"unreachable"
]

/** A probe: this deployment's id, and where the alias stands. */
interface Probe {
	readonly id: string
	readonly stands: Stands
}

const idText = string(characterOf(["d", "p", "l", "_", "0", "a"]), { min: 1, max: 6 })

const probes: Gen<Probe> = (source) => ({
	id: source.draw(idText),
	stands: source.draw(element(STANDS))
})

/** The `whoami` route of the deployment `id`, as the alias would serve it. */
const whoamiOf = (id: string) =>
	Effect.provideService(whoami, Host, {
		environment: EnvironmentName.make("production"),
		deployment: DeploymentId.make(id)
	})

it.effect("a deployment is production exactly when the alias's whoami answers its own id", (ctx) =>
	searched(
		ctx,
		explore(
			{
				suite: "alias probe",
				oracle: {
					kind: "specification",
					name: "the alias names one deployment, and whoami answers VERCEL_DEPLOYMENT_ID whole"
				},
				draw: drawn(probes),
				literal: Formatter.format,
				coverage: required<Stands>(STANDS, { cases: 40, sense: notesOnly }),
				kept: [],
				runs: 200,
				shrink: boundedShrink(40),
				steerEvery: 16,
				caseHang: caseHangMillis
			},
			(probe, c) =>
				Effect.gen(function* () {
					c.note(probe.stands)
					const answering: Record<Stands, string> = {
						"this deployment": probe.id,
						"another deployment": `q${probe.id}`,
						"a longer id": `${probe.id}0`,
						"not 200": probe.id,
						unreachable: probe.id
					}
					const route = yield* whoamiOf(answering[probe.stands])
					const asked: Array<string> = []
					const client = HttpClient.make((request, url) =>
						Effect.gen(function* () {
							asked.push(url.href)
							if (probe.stands === "unreachable") {
								return yield* new HttpClientError.HttpClientError({
									reason: new HttpClientError.TransportError({ request })
								})
							}
							const answer = yield* Effect.promise(() => route(new Request(url.href)))
							const body = yield* Effect.promise(() => answer.text())
							return HttpClientResponse.fromWeb(
								request,
								new Response(body, { status: probe.stands === "not 200" ? 503 : answer.status })
							)
						})
					)
					const serves = yield* aliasServes("/api/den/whoami").pipe(
						Effect.provideService(Host, {
							environment: EnvironmentName.make("production"),
							deployment: DeploymentId.make(probe.id)
						}),
						Effect.provideService(ProductionAlias, { origin: "https://app.example" }),
						Effect.provideService(HttpClient.HttpClient, client)
					)
					assert.deepStrictEqual(asked, ["https://app.example/api/den/whoami"])
					assert.strictEqual(serves, probe.stands === "this deployment")
				})
		)
	)
)
