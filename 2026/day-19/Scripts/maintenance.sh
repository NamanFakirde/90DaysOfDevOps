#!/bin/bash

log_rotation(){
        /home/ubuntu/day-19/log_rotate.sh /var/log/demo_logs >> /var/log/maintenance.log 2>&1
}

backup(){
        /home/ubuntu/day-19/backup.sh /home/ubuntu/day-19/project /home/ubuntu/day-19/backups >> /var/log/maintenance.log 2>&1
}

main(){
        echo -e "\n$(date) : Starting Maintenance... " >> /var/log/maintenance.log
        log_rotation
        backup
        echo "miantenance Completed for today" >> /var/log/maintenance.log
}

main
echo "Successfully written logs to /var/log/maintenance.log"
