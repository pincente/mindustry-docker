#!/bin/bash
CONTAINER_NAME=${CONTAINER_NAME:-mindustry}
BACKUP_DIR=${BACKUP_DIR:-/opt/mindustry/backups}

echo "=== Mindustry Server Monitor ==="
echo ""

echo "Container Status:"
docker ps --filter name="$CONTAINER_NAME" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo ""

echo "Resource Usage:"
docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}" --filter name="$CONTAINER_NAME"
echo ""

echo "Disk Space:"
df -h /opt/mindustry/data 2>/dev/null | tail -1
echo ""

echo "Recent Backups:"
ls -lht "$BACKUP_DIR"/backup-*.tar.gz 2>/dev/null | head -5 || echo "No backups found"
echo ""

echo "Recent Logs (20 lines):"
docker logs --tail=20 "$CONTAINER_NAME" 2>&1 | grep -E "\[I\]|\[W\]|\[E\]" || echo "No recent logs"
echo ""

echo "Health Check:"
docker inspect "$CONTAINER_NAME" --format='{{.State.Health.Status}}' 2>/dev/null
