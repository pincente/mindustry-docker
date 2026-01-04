#!/bin/bash
CONTAINER_NAME=${CONTAINER_NAME:-mindustry}
LAN_IP=${LAN_IP:-192.168.1.100}

echo "=== Mindustry Server Smoke Tests ==="
echo ""

FAILED=0

echo "Test 1: Check Docker installation"
if command -v docker &> /dev/null; then
    echo "  ✓ Docker is installed"
else
    echo "  ✗ Docker is not installed"
    ((FAILED++))
fi

echo ""
echo "Test 2: Check Docker Compose installation"
if docker compose version &> /dev/null; then
    echo "  ✓ Docker Compose is installed"
else
    echo "  ✗ Docker Compose is not installed"
    ((FAILED++))
fi

echo ""
echo "Test 3: Validate docker-compose.yml configuration"
if docker compose config &> /dev/null; then
    echo "  ✓ docker-compose.yml is valid"
else
    echo "  ✗ docker-compose.yml validation failed"
    ((FAILED++))
fi

echo ""
echo "Test 4: Check if .env file exists"
if [ -f .env ]; then
    echo "  ✓ .env file exists"
else
    echo "  ⚠ .env file not found (using defaults)"
fi

echo ""
echo "Test 5: Check if data directory exists"
if [ -d "/opt/mindustry/data" ]; then
    echo "  ✓ Data directory exists"
else
    echo "  ⚠ Data directory does not exist yet"
fi

echo ""
echo "Test 6: Check container status (if running)"
if docker ps --filter name="$CONTAINER_NAME" --format "{{.Names}}" | grep -q "$CONTAINER_NAME"; then
    echo "  ✓ Container is running"
    
    echo ""
    echo "Test 7: Check container health"
    HEALTH=$(docker inspect "$CONTAINER_NAME" --format='{{.State.Health.Status}}' 2>/dev/null)
    if [ "$HEALTH" = "healthy" ] || [ "$HEALTH" = "starting" ]; then
        echo "  ✓ Container health: $HEALTH"
    else
        echo "  ⚠ Container health: $HEALTH"
    fi
    
    echo ""
    echo "Test 8: Check if port 6567 is listening"
    if sudo ss -lntup | rg 6567 | grep -q "$LAN_IP"; then
        echo "  ✓ Port 6567 is listening on $LAN_IP"
    else
        echo "  ⚠ Port 6567 is not listening on expected LAN IP"
    fi
else
    echo "  ⚠ Container is not running"
fi

echo ""
echo "Test 9: Check if scripts are executable"
SCRIPT_DIR="./scripts"
if [ -d "$SCRIPT_DIR" ]; then
    EXECUTABLE_COUNT=0
    for script in "$SCRIPT_DIR"/*.sh; do
        if [ -x "$script" ]; then
            ((EXECUTABLE_COUNT++))
        fi
    done
    echo "  ✓ $EXECUTABLE_COUNT scripts are executable"
else
    echo "  ⚠ Scripts directory not found"
fi

echo ""
echo "=== Test Summary ==="
if [ $FAILED -eq 0 ]; then
    echo "All tests passed!"
    exit 0
else
    echo "$FAILED test(s) failed"
    exit 1
fi
