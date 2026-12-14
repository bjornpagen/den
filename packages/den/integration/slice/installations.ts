import { App } from "#integration/slice/app.ts"
import { Composing } from "#integration/slice/composing.ts"
import { AppLogin, Worker } from "#integration/slice/logins.ts"

/**
 * The slice's installation, keyed `slice` in grizzle.config.ts, which imports it lazily, so only `grizzle generate` and
 * `grizzle check` load it: the app's schema, and its logins, den's worker, the app's, and the app's composing login
 * (composing.ts), whose role composes derived requests into writes of its own.
 */
export const schema = App

export const logins = [Worker, AppLogin, Composing] as const
