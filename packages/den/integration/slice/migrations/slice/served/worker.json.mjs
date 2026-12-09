/**
 * The loader of login worker's served file worker.json, the one module that imports its JSON, which TypeScript
 * reads as its declaration worker.json.d.mts, so no TypeScript program parses it. Written by grizzle generate;
 * grizzle check holds it to the compile.
 */
import file from "./worker.json" with { type: "json" }

export default file
