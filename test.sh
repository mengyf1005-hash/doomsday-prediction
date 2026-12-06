#!/bin/sh
# Gate checks for The End Is Nigh: Funniest Doomsday Prediction one-liner.
# Exit non-zero on any failure.
set -eu
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }

# 1. line.txt exists and is a single line (no newline at all, no embedded newline)
[ -f line.txt ] || fail "line.txt missing"
if [ "$(wc -l < line.txt)" -ne 0 ]; then fail "line.txt contains a newline"; fi

# 2. Character count: 1-200 (gate), UTF-8
CHARS=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
echo "chars: $CHARS"
[ "$CHARS" -ge 1 ] && [ "$CHARS" -le 200 ] || fail "char count $CHARS outside 1-200"
python3 -c "open('line.txt', encoding='utf-8').read()" || fail "line.txt is not valid UTF-8"

# 3. Not only whitespace, exactly one sentence, and commits to a day/date
python3 -c "
import re
s = open('line.txt', encoding='utf-8').read()
assert s.strip(), 'line is only whitespace'
assert s.endswith('.'), 'line does not end with a period'
assert s.count('.') == 1, 'more than one period — not one sentence'
assert re.search(r'(Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday)', s), 'no weekday in line'
assert re.search(r'(January|February|March|April|May|June|July|August|September|October|November|December) \d{1,2}, \d{4}', s), 'no full date in line'
assert 'ball drops' in s, 'reason (ball drops) missing'
print('single sentence with day/date + reason: OK')
"

# 4. main.ts runs and produces byte-identical output across two runs, matching line.txt
rm -rf /tmp/doomsday-out1 /tmp/doomsday-out2
MAKEFUN_OUTPUT_DIR=/tmp/doomsday-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/doomsday-out2 node main.ts
cmp /tmp/doomsday-out1/entry.txt /tmp/doomsday-out2/entry.txt || fail "two runs differ"
cmp /tmp/doomsday-out1/entry.txt line.txt || fail "entry.txt does not match line.txt"
OUT_CHARS=$(python3 -c "print(len(open('/tmp/doomsday-out1/entry.txt', encoding='utf-8').read()))")
[ "$OUT_CHARS" = "$CHARS" ] || fail "output char count $OUT_CHARS != line char count $CHARS"

# 5. No network / no randomness in main.ts (static check), and main.ts contains the line
grep -qE "fetch|http|random|Date|Math\.random" main.ts && fail "main.ts references network/random/time"
grep -q "ball drops in Times Square" main.ts || fail "main.ts does not contain the line"

# 6. No personal info (names, emails, wallet-like strings, phone numbers) in entry files
grep -qiE "@|gmail|0x[0-9a-f]{8}|[0-9]{11}" line.txt main.ts BRIEF.md README.md && fail "possible personal info found"

echo "ALL CHECKS PASSED: $CHARS chars, single sentence, byte-identical runs"
