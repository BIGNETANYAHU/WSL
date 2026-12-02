#!/bin/bash

DATE=$(date +%Y-%m-%d)
BACKUP="task3/backup-$DATE"

mkdir -p task3/reports

if mkdir -p "$BACKUP" 2>> task3/reports/backup-errors.log && \
   cp task3/data/*.log "$BACKUP"/ 2>> task3/reports/backup-errors.log; then
    echo "SUCCESS" > task3/reports/backup-status.txt
else
    echo "FAILED" > task3/reports/backup-status.txt
fi
