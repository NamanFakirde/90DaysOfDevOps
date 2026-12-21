#!/bin/bash

log_file_path="$1"

if [ $# -eq 0 ];then
        echo "Error: No log file path provided"
        exit 1
fi


if [ ! -f "$1" ];then
        echo "Error: File doesn't exist"
        exit 1
fi
