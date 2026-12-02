/**
 * The served workload of login composing, its served file composing.json; composing.d.ts types it as the configuration's
 * login of its name. Written by grizzle generate; grizzle check holds it to the compile.
 */
import * as gRuntime from "@bjornpagen/grizzle/runtime"
import file from "./composing.json" with { type: "json" }

export default gRuntime.servedLogin(file, "composing")
