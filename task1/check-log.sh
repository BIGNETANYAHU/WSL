#!/bin/bash
LOG="$(dirname "$0")/data/app.log"
REPORTS="$(dirname "$0")/reports"
mkdir -p "$REPORTS"
grep 'ERROR' "$LOG" > "$REPORTS/errors.txt"
grep 'ERROR' "$LOG"| sort -u > "$REPORTS/unique-errors.txt"
grep -c 'ERROR' "$LOG" > "$REPORTS/error-count.txt"
grep -c 'WARNING' "$LOG" > "$REPORTS/warning-count.txt"
if grep -q 'ERROR' "$LOG"; then
    echo "FAIL" > "$REPORTS/status.txt"
else
    echo "OK" > "$REPORTS/status.txt"
fi
