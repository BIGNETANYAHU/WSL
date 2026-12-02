#!/bin/bash

mkdir -p task4/reports

grep '^404' task4/data/access.log > task4/reports/client-errors.txt
grep '^5' task4/data/access.log > task4/reports/server-errors.txt

sort -u task4/reports/server-errors.txt > task4/reports/server-error-types.txt
wc -l < task4/reports/server-errors.txt > task4/reports/server-error-count.txt

if grep -q '^5' task4/data/access.log; then
    echo "CRITICAL" > task4/reports/status.txt
else
    echo "OK" > task4/reports/status.txt
fi
