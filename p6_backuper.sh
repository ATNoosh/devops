#!/bin/bash

BACKUP_PATH="$HOME/home_backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_PATH/home_backup_$DATE.tar.gz"

mkdir -p "$BACKUP_PATH"

tar -czf "$BACKUP_FILE" "$HOME" \
    --exclude="$BACKUP_PATH" \
    --exclude="$HOME/.cache"
