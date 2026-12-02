#!/bin/bash

mkdir -p task2/reports

{ find task2/project -type f -name '*.py'; find task2/project -type f -name '*.txt'; } | sort > task2/reports/current.txt
diff task2/reference.txt task2/reports/current.txt > task2/reports/diff.txt

if diff -q task2/reference.txt task2/reports/current.txt > /dev/null; then
    echo "UNCHANGED" > task2/reports/status.txt
else
    echo "CHANGED" > task2/reports/status.txt
fi

wc -l < task2/reports/current.txt > task2/reports/file-count.txt
