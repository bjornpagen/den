/**
 * The served workload of login worker, its served file worker.json, typed as the configuration's login of its
 * name: an application imports it whole. Written by grizzle generate; grizzle check holds it to the compile.
 */
import { servedLogin } from "@bjornpagen/grizzle/runtime"
import type config from "../../../grizzle.config.ts"
import file from "./worker.json" with { type: "json" }

export default servedLogin<typeof config, "worker">(file, "worker")
