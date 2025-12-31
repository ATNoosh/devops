#!/bin/bash

BACKUP_PATH="/var/log/passwd_backup"
CURRENT_DATE=$(date +%Y-%m-%d)
OUTPUT_FILE="$BACKUP_PATH/passwd_$CURRENT_DATE.txt"
mkdir -p "$BACKUP_PATH"
awk -F: '{print $1 ":" $3}' /etc/passwd > "$OUTPUT_FILE"
find "$BACKUP_PATH" -type f -name "passwd_*.txt" -mtime +2 -delete
LOG_FILE="/var/log/passwd_backup.log"
echo "$(date +%Y-%m-%d\ %H:%M:%S) - Backup saved to $OUTPUT_FILE" >> $LOG_FILE
echo "$(date +%Y-%m-%d\ %H:%M:%S) - Old backups deleted" >> $LOG_FILE

