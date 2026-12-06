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

mkdirSync(OUTPUT_DIR, { recursive: true });
writeFileSync(join(OUTPUT_DIR, "entry.txt"), LINE, "utf8");
