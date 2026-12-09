/**
 * The loader of login app's served file app.json, the one module that imports its JSON, which TypeScript
 * reads as its declaration app.json.d.mts, so no TypeScript program parses it. Written by grizzle generate;
 * grizzle check holds it to the compile.
 */
import file from "./app.json" with { type: "json" }

export default file
