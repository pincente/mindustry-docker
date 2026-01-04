#!/bin/bash
VERSION=${1:-}

if [ -z "$VERSION" ]; then
    echo "Usage: $0 <version>"
    echo "Example: $0 v154.3"
    exit 1
fi

echo "Updating to Mindustry $VERSION"
sed -i "s/^MINDUSTRY_VERSION=.*/MINDUSTRY_VERSION=$VERSION/" .env

echo "Rebuilding container..."
docker compose up -d --build

if [ $? -eq 0 ]; then
    echo "Update completed successfully"
    echo "New container: $(docker ps --filter name=mindustry --format '{{.Image}}')"
else
    echo "Update failed"
    exit 1
fi
