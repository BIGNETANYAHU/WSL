#!/bin/bash

mkdir -p task5/reports

cat files.txt | xargs cat > reports/combined.txt 2> reports/read-errors.txt

wc -l < reports/combined.txt > reports/line-count.txt

sort -u reports/combined.txt > reports/unique-lines.txt

if [ -s reports/read-errors.txt ]; then
    echo "PARTIAL" > reports/status.txt
else
    echo "COMPLETE" > reports/status.txt
fi
