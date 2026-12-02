/**
 * The served workload of login app, its served file app.json; app.d.ts types it as the configuration's
 * login of its name. Written by grizzle generate; grizzle check holds it to the compile.
 */
import * as gRuntime from "@bjornpagen/grizzle/runtime"
import file from "./app.json" with { type: "json" }

export default gRuntime.servedLogin(file, "app")
