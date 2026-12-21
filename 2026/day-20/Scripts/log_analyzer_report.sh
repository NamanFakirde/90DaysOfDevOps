#!/bin/bash

log_file_path="$1"

if [ $# -eq 0 ];then
        echo "ERROR: No file path provided"
        exit 1
fi

if [ ! -f "$1" ];then
        echo "ERROR: File doesn't exist"
        exit 1
fi


total_line_processed=$(wc -l < "$1")

total_error_count=$(grep -c "ERROR" "$1")

critical_events=$(grep -n "CRITICAL" "$1" )

top_error_msg=$(grep "ERROR" "$1" | awk '{$1=$2=$3=""; print}' | sort | uniq -c | sort -rn | head -5)

summary_report="log_report_$(date +%Y-%m-%d).txt"
{
        echo "Date of analysis: $(date)"
        echo "Log file name: $1"
        echo "Total line processed: $total_line_processed"
        echo "Total error count: $total_error_count"
        echo "--- Top 5 Error Messages ---"
        echo "$top_error_msg"
        echo ""
        echo "--- Critical Events ---"
        echo "$critical_events"
        echo ""

} | tee "$summary_report"

echo "Summary report generated: $summary_report"


archive_dir="./archive"

if [ ! -d "$archive_dir" ];then
        mkdir "$archive_dir"
fi

mv "$1" "$archive_dir/"

echo "$1" moved to "$archive_dir/"

echo "Log analysis completed."
