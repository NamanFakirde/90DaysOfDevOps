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

error_msg=$(grep "ERROR" "$1" | awk '{$1=$2=$3=""; print}' | sort | uniq -c | sort -rn | head -5)

echo "--- Top 5 Error Messages ---"
echo "$error_msg"
