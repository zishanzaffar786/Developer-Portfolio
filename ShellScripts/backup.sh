
#!/bin/bash

# Author: Zishan Zaffar
# Project: Developer Ecosystem Portfolio
# Purpose: Create a compressed backup of a directory

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Directory does not exist: $SOURCE_DIR"
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "Source: $SOURCE_DIR"
    echo "Backup: $BACKUP_FILE"
    echo "Size: $SIZE"

    echo "$TIMESTAMP | $SOURCE_DIR | $BACKUP_FILE | $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    exit 1
fi
