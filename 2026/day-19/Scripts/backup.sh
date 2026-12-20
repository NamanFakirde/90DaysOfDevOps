#!/bin/bash

src="$1"
dest="$2"

usage(){
        echo "Usage: ./backup.sh source/path destination/path"
        echo "Example: ./backup.sh /home/ubuntu/day19/source /home/ubuntu/day19/dest"
        echo "Provide source and destination"
        exit 1
}


check_src_dest(){
        if [[ ! -d "$src" ]];then
                echo "Source directory doesn't exists"
                exit 1
        fi
        if [[ ! -d "$dest" ]];then
                echo "Destination directory doesn't exists"
                exit 1
        fi
}


backup(){
        echo "====Taking Backup====="
        timestamp=$(date +%Y-%m-%d-%H-%M-%S)
        archive_name="backup-$timestamp.tar.gz"
        archive_path="$dest/$archive_name"

        if tar -czf "$archive_path" -C "$src" .; then
                echo "backup Complete"
        else
                echo "Error: Backup failed" >&2
                rm -f -- "$archive_path"
                exit 1
        fi
}


verify_backup(){
        echo "=====Verifying Backup====="

        if [[ -f "$archive_path" ]];then
                if tar -tzf "$archive_path" > /dev/null; then
                        echo "Backup verified successfully"
                else
                        echo "Error: backup archive is corrupted" >&2
                        exit 1
                fi
        else
                echo "Error: Backup archive does not exist" >&2
                exit 1
        fi
}


print_file(){
        echo "=====Backup Taken====="
        echo "Archive Name: $archive_name"
        echo "Size: $(ls -lh "$archive_path" | awk '{print $5}')"
}

delete(){
        archives=$(find "$dest" -maxdepth 1 -type f -name "backup-*.tar.gz" -mtime +14)
        if [ -n "$archives" ]; then
                echo "=====Removing archives Older than 14 days====="

                for file in $archives; do
                        if rm -- "$file"; then
                                echo "Removed Archives ; $file"
                        else
                                echo "Error: Unable to remove $file"
                        fi
                done
        else
                echo "No Old backups found"
        fi
}


if [ $# -ne 2 ]; then
        usage
fi

check_src_dest
backup
verify_backup
print_file
delete
