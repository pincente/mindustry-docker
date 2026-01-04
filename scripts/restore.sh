#!/bin/bash
BACKUP_DIR=${BACKUP_DIR:-/opt/mindustry/backups}
DATA_DIR=${DATA_DIR:-/opt/mindustry/data}

if [ -z "$1" ]; then
    echo "Usage: $0 <backup_file>"
    echo "Available backups:"
    ls -lht "$BACKUP_DIR"/backup-*.tar.gz 2>/dev/null || echo "No backups found"
    exit 1
fi

BACKUP_FILE="$BACKUP_DIR/$1"
if [ ! -f "$BACKUP_FILE" ]; then
    echo "Backup file not found: $BACKUP_FILE"
    exit 1
fi

echo "Restoring from: $BACKUP_FILE"
sudo tar -xzf "$BACKUP_FILE" -C "$(dirname "$DATA_DIR")" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Restore completed successfully"
    echo "Restarting container..."
    docker compose restart
else
    echo "Restore failed"
    exit 1
fi
