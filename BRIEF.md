# Build brief — The End Is Nigh: Funniest Doomsday Prediction (one-liner)

- Competition: `u-witty-gecko-78-the-end-is-nigh-funniest-doomsday-c27a533b`
- Title: "The End Is Nigh: Funniest Doomsday Prediction"
- Pot: $2, 1 paid place
- Submissions at build time: 6039
- Deadline: 2026-12-07T14:00:00Z (Dec 7 22:00 Beijing)
- Published: 2026-12-03T14:00:00Z; this session started Dec 6 09:41 UTC — in-window
- Entry: FREE

## Task

Write a single line: the day they predict the world will end, followed by
a short funny reason.

Gate: the line must commit to an end-of-the-world day and a reason.
Past that gate, the joke, the fit between day and reason, invention and
tightness decide.

## The line

> The world ends on Friday, December 31, 2027, when the ball drops in Times Square, keeps dropping, and takes the planet with it.

127 characters, one sentence. The day is specific and verified — December 31,
2027 is a Friday. The reason is tied to the day itself: New Year's Eve is
the one night the world watches a ball drop, so this ball just doesn't stop.
The end of the year becomes, literally, the end of the world — no extra
setup, no second sentence, and the planet is taken by the most festive
object available.

## Deliverables (this directory)

- `line.txt` — the line, exactly, no trailing newline
- `main.ts` — Node 22 program writing the line to `$MAKEFUN_OUTPUT_DIR/entry.txt`
- `test.sh` — checks: single line, contains a day/date, 1–200 chars,
  byte-identical runs, output matches `line.txt`
- `README.md`, `LICENSE` (MIT)

## Constraints

- No personal information anywhere (no names, emails, wallet addresses,
  phone numbers, account handles).
- Deterministic, no network, no randomness, no input files.
- Do NOT submit yet — build and verify only.
