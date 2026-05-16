#!/bin/bash

DB_USER="root"
DB_NAME="cron_db"

echo "Trying to Make Backup data "
backup_dir="/var/www/databackup"
timestamp=$(date +'%Y%m%d_%H%M%S')
backup_file="$backup_dir/backup_data_$timestamp.sql"

mysqldump -u $DB_USER $DB_NAME > $backup_file
echo "$backup_file done BackUp"