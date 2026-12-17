#!/bin/bash
# Script Name: backup.sh
# Description: Automates directory backup and cleans up old archives.

SOURCE_DIR="/etc"
BACKUP_DIR="/var/backups/linux_configs"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/config_backup_$TIMESTAMP.tar.gz"

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIR"

echo "Starting backup of $SOURCE_DIR..."

# Create compressed tar archive
tar -czf "$BACKUP_FILE" "$SOURCE_DIR" 2>/dev/null

if [ $? -eq 0 ]; then
  echo "SUCCESS: Backup created at $BACKUP_FILE"
else
  echo "ERROR: Backup failed!"
  exit 1
fi

# Delete backups older than 7 days to save disk space
find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -exec rm -f {} \;
echo "Old backups (older than 7 days) cleaned up."
