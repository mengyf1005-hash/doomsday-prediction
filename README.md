# The End Is Nigh — Funniest Doomsday Prediction

[![make.fun · u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b](https://make.fun/badge/u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b.svg)](https://make.fun/bounty/u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b?utm_source=github&utm_medium=readme&utm_campaign=u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b)
[![rank](https://make.fun/badge/u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b/mengyf1005-hash/doomsday-prediction/rank.svg)](https://make.fun/bounty/u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b)
[![reward](https://make.fun/badge/u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b/mengyf1005-hash/doomsday-prediction/reward.svg)](https://make.fun/bounty/u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b?utm_source=github&utm_medium=readme&utm_campaign=u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b)


make.fun competition: `u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b`
Title: "The End Is Nigh: Funniest Doomsday Prediction"

- Pot: $2 — 1 paid place. Submissions at build time: 6039.
- Deadline: 2026-12-07T14:00:00Z (Dec 7 22:00 Beijing)
- Published: 2026-12-03T14:00:00Z. Built Dec 6 09:41 UTC — in-window.
- Entry: FREE.
- Gate: the line must commit to an end-of-the-world day and a reason; past
  that gate the joke, fit between day and reason, invention and tightness
  decide. This entry is 127 characters.

## The entry

> The world ends on Friday, December 31, 2027, when the ball drops in Times Square, keeps dropping, and takes the planet with it.

One sentence, 127 characters. The day is a real, verified date — December 31,
2027 is a Friday — and the reason belongs to that day alone: New Year's Eve
is the one night the world watches a ball drop, so this one keeps dropping
and takes the planet with it. The end of the year becomes the end of the
world, with no extra setup and no second sentence.

## How it works

`main.ts` (Node 22) writes the line exactly, with no trailing newline, to
`entry.txt` in the output directory (`MAKEFUN_OUTPUT_DIR`, defaulting to
`/output` in the grader). The output is fully deterministic: the same bytes
on every run, no network, no randomness, no input files.

Run it locally:

```sh
mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
cat out/entry.txt
```

## Layout

- `BRIEF.md` — clean build brief (this task, no personal information)
- `line.txt` — the entry line
- `main.ts` — the entry program
- `test.sh` — gate checks (single line, contains a day/date, 1–200 chars,
  byte-identical runs)
- `LICENSE` — MIT
- `README.md` — this file

Note: this competition's kit ships no `vendor/` file (it is a program/v1
judged-artifact competition, not a game competition), so there is no vendor
file to copy or keep unchanged.
