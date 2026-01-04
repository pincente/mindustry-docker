#!/bin/bash
MAPS_DIR=${MAPS_DIR:-/opt/mindustry/data/config/maps}

if [ -z "$1" ]; then
    echo "Usage: $0 <map_file.msav>"
    echo "Installing maps to: $MAPS_DIR"
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "File not found: $1"
    exit 1
fi

sudo cp "$1" "$MAPS_DIR/"
echo "Installed: $1 to $MAPS_DIR"

ls -lh "$MAPS_DIR"/"$(basename "$1")"
