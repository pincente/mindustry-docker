#!/bin/bash
CONTAINER_NAME=${CONTAINER_NAME:-mindustry}

echo "Rotating logs..."

docker exec "$CONTAINER_NAME" sh -c 'find /data/config/logs -name "*.txt" -type f -mtime +7 -delete' 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Log rotation completed"
else
    echo "Log rotation failed"
    exit 1
fi
