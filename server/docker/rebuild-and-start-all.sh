#!/bin/bash
# Quick script to rebuild all servers and start Docker services
# This script builds all servers and starts all services

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "=========================================="
echo "DarkEden v670 - Rebuild All & Start"
echo "=========================================="

# Build loginserver
echo ""
echo "Building loginserver..."
bash "$SCRIPT_DIR/build-loginserver.sh" || { echo "ERROR: Loginserver build failed"; exit 1; }

# Build sharedserver
echo ""
echo "Building sharedserver..."
bash "$SCRIPT_DIR/build-sharedserver.sh" || { echo "ERROR: Sharedserver build failed"; exit 1; }

# Build gameserver
echo ""
echo "Building gameserver..."
bash "$SCRIPT_DIR/build-gameserver.sh" || { echo "ERROR: Gameserver build failed"; exit 1; }

# Start all services
echo ""
echo "Starting all Docker services..."
cd "$SCRIPT_DIR"
docker compose up -d || { echo "ERROR: Failed to start services"; exit 1; }

# Check status
echo ""
echo "Service status:"
docker compose ps

echo ""
echo "=========================================="
echo "✅ All services built and started!"
echo ""
echo "To view logs:"
echo "  docker compose logs -f"
echo "=========================================="

