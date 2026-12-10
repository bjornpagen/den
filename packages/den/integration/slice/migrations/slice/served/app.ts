/**
 * The served workload of login app, its served file app.json, typed as the configuration's login of its
 * name: an application imports it whole. It imports the file through its loader, which TypeScript reads as its
 * declaration app.json.d.mts, so no TypeScript program parses its JSON. Written by grizzle generate;
 * grizzle check holds it to the compile.
 */
import * as gRuntime from "@bjornpagen/grizzle/runtime"
import { Result } from "effect"
import type config from "../../../grizzle.config.ts"
import file from "./app.json.mjs"

const login = "app"

export default Result.getOrThrow(gRuntime.servedLogin<typeof config, typeof login>(file, login))
