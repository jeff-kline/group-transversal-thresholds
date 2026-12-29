#!/usr/bin/env bash
# Run from lean/. Build one Lake target through a bounded logger. Keeps Lake's exit status and fails on any
# warning other than "declaration uses 'sorry'" (and on sorry warnings unless lean/ALLOW_SORRY exists).
set -uo pipefail
target="${1:-Quarter}"
[[ $target =~ ^(Quarter)(\.[[:alnum:]_]+)*$ ]] || { echo "bad target"; exit 2; }
mkdir -p ../build/lean-logs
logfile="../build/lean-logs/$target.log"; countfile="../build/lean-logs/$target.counts"
: > "$logfile"
lake build "$target" 2>&1 | LC_ALL=C awk -v logfile="$logfile" -v countfile="$countfile" -f scripts/build-log.awk
status=${PIPESTATUS[0]}
echo "saved log: $(wc -l < "$logfile") lines; last Built line: $(grep -n 'Built' "$logfile" | tail -1 | cut -c1-120)"
if [ "$status" -ne 0 ]; then echo "lake build failed with status $status"; exit "$status"; fi
read -r sorries other advisory < "$countfile"
if [ "$other" -gt 0 ]; then echo "FAIL: $other warnings other than sorry"; exit 1; fi
# Module advisories (plain `import Mathlib` outside the module system) fail only in strict mode.
if [ "$advisory" -gt 0 ] && [ ! -f ALLOW_SORRY ]; then echo "FAIL: $advisory module advisories"; exit 1; fi
[ "$advisory" -gt 0 ] && echo "NOTE: $advisory module advisories (tolerated while ALLOW_SORRY exists)"
if [ "$sorries" -gt 0 ] && [ ! -f ALLOW_SORRY ]; then echo "FAIL: sorry warnings present without ALLOW_SORRY"; exit 1; fi
echo "OK: no warnings other than sorry ($sorries sorry warnings)."
