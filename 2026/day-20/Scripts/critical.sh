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

critical_line=$(grep -n  "CRITICAL" "$1")

echo "--- Critical Events ---"
echo "$critical_line"