#!/bin/bash
# Module 2: Backup and Restore
BACKUP_DIR="$HOME/Lab7_Capstone/backups"
mkdir -p "$BACKUP_DIR"

echo "=================================="
echo "       BACKUP MANAGEMENT"
echo "=================================="

if [ "$1" == "restore" ]; then

    ARCHIVE="$2"
    DESTINATION="$3"

    if [ ! -f "$ARCHIVE" ]; then
        echo "Error: Backup archive not found!"
        exit 1
    fi

    if [ -z "$DESTINATION" ]; then
        echo "Usage: ./backup.sh restore archive.tar.gz destination"
        exit 1
    fi

    mkdir -p "$DESTINATION"

    tar -xzf "$ARCHIVE" -C "$DESTINATION"

    if [ $? -eq 0 ]; then
        echo "Restore completed successfully!"
    else
        echo "Restore failed!"
        exit 1
    fi

    exit 0
fi

SOURCE="$1"
DESTINATION="$2"

if [ -z "$SOURCE" ] || [ -z "$DESTINATION" ]; then
    echo "Usage: ./backup.sh source_directory destination_directory"
    exit 1
fi

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory does not exist!"
    exit 1
fi

mkdir -p "$DESTINATION"

TIMESTAMP=$(date +%Y%m%d_%H%M%S)

ARCHIVE="$DESTINATION/backup_$TIMESTAMP.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup file: $ARCHIVE"
else
    echo "Backup failed!"
    exit 1
fi
