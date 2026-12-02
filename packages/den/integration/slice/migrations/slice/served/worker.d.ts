/**
 * The type of login worker's served module, worker.js: the configuration's login of its name. Written by grizzle
 * generate; grizzle check holds it to the compile.
 */
import type * as gRuntime from "@bjornpagen/grizzle/runtime"
import type config from "../../../grizzle.config.ts"

declare const login: gRuntime.ServedLogin<gRuntime.LoginNamed<typeof config, "worker">>
export default login
