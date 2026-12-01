/**
 * The served workload of login composing, its served file composing.json, typed as the configuration's login of its
 * name: an application imports it whole. Written by grizzle generate; grizzle check holds it to the compile.
 */
import { servedLogin } from "@bjornpagen/grizzle/runtime"
import type config from "../../../grizzle.config.ts"
import file from "./composing.json" with { type: "json" }

export default servedLogin<typeof config, "composing">(file, "composing")
