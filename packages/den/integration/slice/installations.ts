import { App } from "#integration/slice/app.ts"
import { Composing } from "#integration/slice/composing.ts"
import { AppLogin, Worker } from "#integration/slice/logins.ts"

/**
 * The slice's installations, which grizzle.config.ts imports lazily, so only `grizzle generate` and `grizzle check` load
 * them: the app's schema, and its logins, den's worker, the app's, and the app's composing login (composing.ts), whose
 * role composes derived requests into writes of its own.
 */
export const schemas = [App] as const

export const logins = [Worker, AppLogin, Composing] as const
