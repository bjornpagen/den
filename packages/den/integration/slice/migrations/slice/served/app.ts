/**
 * The served workload of login app, its served file app.json, typed as the configuration's login of its
 * name: an application imports it whole. Written by grizzle generate; grizzle check holds it to the compile.
 */
import { servedLogin } from "@bjornpagen/grizzle/runtime"
import type config from "../../../grizzle.config.ts"
import file from "./app.json" with { type: "json" }

export default servedLogin<typeof config, "app">(file, "app")
