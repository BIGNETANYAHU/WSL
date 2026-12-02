#!/bin/bash

if [ $# -lt 3 ] || [ $# -gt 4 ]; then
    echo "Usage: $0 <incoming> <processed> <rejected> [log_file]"
    exit 1
fi

input_dir="$1"
processed_dir="$2"
rejected_dir="$3"
log_file="${4:-logs/pipeline.log}"

if [[ ! -d "$input_dir" ]]; then
    echo "Input directory does not exist"
    exit 2
fi

mkdir -p "$processed_dir" "$rejected_dir" logs

log()
{
    echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$log_file"
}

log "Pipeline started"

processed_count=0
rejected_count=0
expected_header="order_id,customer_id,country,amount,status"

for file in "$input_dir"/*.csv; do
    [ -e "$file" ] || continue
    filename=$(basename "$file")
    log "Processing $filename"

    header=$(head -n 1 "$file")
    line_count=$(wc -l < "$file")

    if [ "$header" = "$expected_header" ] && [ "$line_count" -gt 1 ]; then
        cp "$file" "$processed_dir/"
        processed_count=$((processed_count + 1))
        log "ACCEPTED $filename"
    else
        cp "$file" "$rejected_dir/"
        rejected_count=$((rejected_count + 1))
        log "REJECTED $filename"
    fi
done

log "Pipeline finished"

echo "Processing finished"
echo "Accepted: $processed_count"
echo "Rejected: $rejected_count"

if [ "$rejected_count" -eq 0 ]; then
    exit 0
else
    exit 3
fi
