/**
 * The loader of login composing's served file composing.json, the one module that imports its JSON, which TypeScript
 * reads as its declaration composing.json.d.mts, so no TypeScript program parses it. Written by grizzle generate;
 * grizzle check holds it to the compile.
 */
import file from "./composing.json" with { type: "json" }

export default file
