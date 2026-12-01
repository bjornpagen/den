import net from "node:net"
import * as g from "@bjornpagen/grizzle"
import { Config, Effect } from "effect"
import pgDriver from "pg"

/**
 * The slice's configuration. `grizzle generate` and `grizzle check` never call its connection; `grizzle migrate` and
 * `grizzle uninstall`, which a suite runs for its own database, call it with the suite's database, role prefix,
 * cluster CA and owner password in the process's environment (support/slice.ts). Every installation of it is a suite's,
 * under its template's role prefix, `t` and the last twelve hex digits of its build's key (support/slice.ts
 * templatePrefixOf), so the longest prefix is 13 bytes (rolePrefixBytes). Its installations (installations.ts) are
 * imported only by the commands that compile them.
 */
export default g.defineConfig({
	installations: () => import("#integration/slice/installations.ts"),
	migrations: "migrations",
	rolePrefixBytes: 13,
	connection: Effect.gen(function* () {
		const connection: g.MigrationConnectionConfig = {
			driver: pgDriver,
			transport: {
				kind: "sslRequest",
				host: "localhost",
				port: yield* Config.Int("DEN_PG_PORT"),
				open: () => new net.Socket(),
				ca: yield* Config.String("DEN_PG_CA"),
				servername: "localhost"
			},
			database: yield* Config.String("DEN_DATABASE"),
			role: yield* Config.String("DEN_PG_ROLE"),
			rolePrefix: yield* Config.String("DEN_ROLE_PREFIX"),
			password: () =>
				Config.Redacted("DEN_PG_PASSWORD").pipe(
					Effect.mapError((cause) => new g.CredentialError({ cause }))
				)
		}
		return connection
	})
})
