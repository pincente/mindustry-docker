#!/bin/bash
BACKUP_DIR=${BACKUP_DIR:-/opt/mindustry/backups}
DATA_DIR=${DATA_DIR:-/opt/mindustry/data}

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_FILE="$BACKUP_DIR/backup-$TIMESTAMP.tar.gz"

echo "Creating backup: $BACKUP_FILE"
sudo tar -czf "$BACKUP_FILE" -C "$(dirname "$DATA_DIR")" "$(basename "$DATA_DIR")" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Backup completed successfully"
    ls -lh "$BACKUP_FILE"
else
    echo "Backup failed"
    exit 1
fi
