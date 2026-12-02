/**
 * The served workload of login worker, its served file worker.json; worker.d.ts types it as the configuration's
 * login of its name. Written by grizzle generate; grizzle check holds it to the compile.
 */
import * as gRuntime from "@bjornpagen/grizzle/runtime"
import file from "./worker.json" with { type: "json" }

export default gRuntime.servedLogin(file, "worker")
