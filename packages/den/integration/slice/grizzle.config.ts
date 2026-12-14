import net from "node:net"
import * as g from "@bjornpagen/grizzle"
import * as gRuntime from "@bjornpagen/grizzle/runtime"
import { Config, Data, Effect, Redacted } from "effect"
import pgDriver from "pg"

/** The suite's role prefix in DEN_ROLE_PREFIX is no role prefix grizzle admits, `why` its rule's words. */
class RolePrefixRefused extends Data.TaggedError("RolePrefixRefused")<{ readonly why: string }> {}

/**
 * The slice's configuration. `grizzle generate` and `grizzle check` never call its connection; `grizzle migrate` and
 * `grizzle uninstall`, which a suite runs for its own database, call it with the suite's database, role prefix,
 * cluster CA and owner password in the process's environment (support/slice.ts). Every installation of it is a suite's,
 * under its template's role prefix, `t` and the last twelve hex digits of its build's key (support/slice.ts
 * templatePrefixOf), so the longest prefix is 13 bytes (rolePrefixBytes). Each login signs in by a password the owner's
 * derives, the owner's password and then the login's role, so only who holds the owner's password knows it and each
 * login's differs from every other's. Its database is a suite's on this machine's PostgreSQL 19, which preloads
 * pg_plan_advice (planAdvice). Its one installation, keyed `slice` (installations.ts), is imported only by the commands
 * that compile it.
 */
export default g.defineConfig({
	installations: { slice: () => import("#integration/slice/installations.ts") },
	migrations: "migrations",
	rolePrefixBytes: 13,
	planAdvice: "pinned",
	connection: Effect.gen(function* () {
		const prefixText = yield* Config.String("DEN_ROLE_PREFIX")
		const connection: g.MigrationConnectionConfig = {
			driver: pgDriver,
			transport: {
				kind: "directTls",
				host: "localhost",
				port: yield* Config.Int("DEN_PG_PORT"),
				open: () => new net.Socket(),
				ca: yield* Config.String("DEN_PG_CA"),
				servername: "localhost",
				routing: { kind: "direct" },
				credential: {
					kind: "password",
					password: () =>
						Config.Redacted("DEN_PG_PASSWORD").pipe(
							Effect.mapError((cause) => new g.CredentialRefused({ cause }))
						)
				}
			},
			database: yield* Config.String("DEN_DATABASE"),
			role: yield* Config.String("DEN_PG_ROLE"),
			roleSpace: {
				kind: "prefixed",
				prefix: yield* gRuntime.rolePrefixOf(prefixText).pipe(
					Effect.fromResult,
					Effect.mapError(
						(fault) => new RolePrefixRefused({ why: gRuntime.rolePrefixFaultText(fault) })
					)
				)
			},
			signIn: (login) =>
				Config.Redacted("DEN_PG_PASSWORD").pipe(
					Effect.mapBoth({
						onSuccess: (owner): g.SignIn => ({
							kind: "password",
							password: Redacted.make(`${Redacted.value(owner)}:${login}`)
						}),
						onFailure: (cause) => new g.CredentialRefused({ cause })
					})
				)
		}
		return connection
	})
})
