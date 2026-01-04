#!/bin/bash
CONTAINER_NAME=${CONTAINER_NAME:-mindustry}

if [ -z "$1" ]; then
    echo "Usage: $0 <command>"
    echo "Commands: maps, host, gameover, config, status"
    exit 1
fi

sudo docker exec "$CONTAINER_NAME" sh -c "printf \"$1\n\" > /proc/1/fd/0" 2>/dev/null
