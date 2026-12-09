/** The app's roster of flows; `den generate` writes it, and nothing edits it. */
import type { Ledger } from "@bjornpagen/den/runtime/ledger"
import type { Ledgers } from "@bjornpagen/den/runtime/turn"

/** The app's flows, in the order its census ticks them. */
export const flows = [
	"Chain",
	"Fan",
	"Sync",
	"Retry",
	"Assign",
	"Review",
	"Writeback",
	"Clock"
] as const

/** A flow of the app's roster. */
export type Flow = (typeof flows)[number]

/** The app's ledgers, one of every flow of its roster by its name: what den's runtime serves the app's wakes and ticks its census over. */
export const ledgersOf = <R>(of: { readonly [K in Flow]: Ledger<R, K> }): Ledgers<R, Flow> => ({
	roster: flows,
	of
})
