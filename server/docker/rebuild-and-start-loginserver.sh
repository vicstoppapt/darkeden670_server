#!/bin/bash
# Quick script to rebuild loginserver and start Docker services
# This script builds the loginserver and starts all services

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"
DEV_WORKSTATION_DIR="$PROJECT_ROOT/server/dev-workstation"
BIN_DIR="$DEV_WORKSTATION_DIR/bin"

echo "=========================================="
echo "DarkEden v670 - Rebuild Login Server & Start"
echo "=========================================="

# Step 1: Build loginserver binary
echo ""
echo "[STEP 1] Building loginserver binary..."
cd "$DEV_WORKSTATION_DIR"

# Build Core library
if [ ! -f "lib/libCore.a" ]; then
    echo "Building Core library..."
    cd src/Core
    make clean || true
    make -j$(nproc) || { echo "ERROR: Core library build failed"; exit 1; }
    cd ../server
else
    echo "Core library already built, skipping..."
    cd src/server
fi

# Build LoginServerPackets
if [ ! -f "lib/libLoginServerPackets.a" ]; then
    echo "Building LoginServerPackets library..."
    cd ../Core
    make clean || true
    make -j$(nproc) allloginserver || { echo "ERROR: LoginServerPackets build failed"; exit 1; }
    cd ../server
else
    echo "LoginServerPackets library already built, skipping..."
fi

# Build database libraries
if [ ! -f "lib/libDatabase.a" ]; then
    echo "Building database libraries..."
    cd database
    make clean || true
    make -j$(nproc) || { echo "ERROR: Database libraries build failed"; exit 1; }
    cd ..
else
    echo "Database libraries already built, skipping..."
fi

# Build loginserver
echo "Building loginserver..."
cd loginserver
make clean || true
make -j$(nproc) || { echo "ERROR: loginserver build failed"; exit 1; }
cd ../../..

echo "✅ Loginserver binary built successfully"

# Step 2: Copy binary to Docker context
echo ""
echo "[STEP 2] Copying loginserver binary to Docker context..."
mkdir -p "$SCRIPT_DIR/loginserver"
cp "$BIN_DIR/loginserver" "$SCRIPT_DIR/loginserver/" || { echo "ERROR: Failed to copy binary"; exit 1; }
chmod +x "$SCRIPT_DIR/loginserver/loginserver"
echo "✅ Binary copied"

# Step 3: Build Docker image
echo ""
echo "[STEP 3] Building Docker loginserver image..."
cd "$SCRIPT_DIR"
docker compose build loginserver || { echo "ERROR: Docker build failed"; exit 1; }
echo "✅ Docker image built"

# Step 4: Start all services
echo ""
echo "[STEP 4] Starting Docker services..."
docker compose up -d || { echo "ERROR: Failed to start services"; exit 1; }

# Step 5: Wait a moment and check status
echo ""
echo "[STEP 5] Checking service status..."
sleep 2
docker compose ps

echo ""
echo "=========================================="
echo "✅ All services started!"
echo ""
echo "To view logs:"
echo "  docker compose logs -f loginserver"
echo "  docker compose logs -f sharedserver"
echo "  docker compose logs -f gameserver"
echo ""
echo "To stop services:"
echo "  docker compose down"
echo "=========================================="

