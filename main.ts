// The End Is Nigh: Funniest Doomsday Prediction
// make.fun competition: u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b
//
// Writes the single entry line to /output/entry.txt.
// Outside the grader, run:  mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "The world ends on Friday, December 31, 2027, when the ball drops in Times Square, keeps dropping, and takes the planet with it.";

const OUTPUT_DIR = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";

// Fail-fast guard: the entry line must pass the competition gate before
// anything is written. Gate (from test.sh / BRIEF.md): 1-200 characters,
// non-empty, exactly one line, exactly one sentence ending with a period.
if (LINE.trim().length === 0) {
  throw new Error("entry line is empty");
}
if (LINE.length < 1 || LINE.length > 200) {
  throw new Error(`entry line is ${LINE.length} chars, outside the 1-200 gate`);
}
if (LINE.includes("\n") || LINE.includes("\r")) {
  throw new Error("entry line must be a single line");
}
if (!LINE.endsWith(".")) {
  throw new Error("entry line must end with a period");
}
if (LINE.split(".").length - 1 !== 1) {
  throw new Error("entry line must be exactly one sentence");
}

mkdirSync(OUTPUT_DIR, { recursive: true });
writeFileSync(join(OUTPUT_DIR, "entry.txt"), LINE, "utf8");
