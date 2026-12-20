#!/bin/bash

LOG_DIR="$1"
gzip_count=0
delete_count=0

usage(){
        echo "Usage : ./log_rotate.sh /var/log/demo"
        echo "Provide the path of log file you want to rotate"
        echo " Example: /var/log/nginx"
        exit 1
}

check_dir_exist(){
        if [[ ! -d "$LOG_DIR" ]];then
                echo "ERROR: No such directory exist"
                exit 1
        fi
}

compress_file(){
        files=$(find "$LOG_DIR" -type f -name "*.log*" -mtime +7)
        for file in $files;do
                if [[ $file != *.gz ]];then
                        gzip -- "$file"
                        gzip_count=$((gzip_count + 1))
                fi
        done
}

delete_file(){
        zip_file=$(find "$LOG_DIR" -name "*.gz" -mtime +30)
        for file in $zip_file;do
                rm -- "$file"
                delete_count=$((delete_count + 1))
        done
}

if [ $# -eq 0 ];then
        usage
fi

check_dir_exist
compress_file
delete_file

echo "Total log files zipped: $gzip_count"
echo "Total zip files deleted: $delete_count"
