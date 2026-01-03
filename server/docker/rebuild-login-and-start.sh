#!/bin/bash
# Rebuild loginserver with debug logging and start all services
# Run this from WSL: bash rebuild-login-and-start.sh

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"
DEV_WORKSTATION_DIR="$PROJECT_ROOT/server/dev-workstation"
BIN_DIR="$DEV_WORKSTATION_DIR/bin"

echo "=========================================="
echo "DarkEden v670 - Rebuild Login & Start"
echo "=========================================="
echo ""

# Step 1: Build loginserver
echo "[1/5] Building loginserver binary..."
cd "$DEV_WORKSTATION_DIR"

# Core library
if [ ! -f "lib/libCore.a" ]; then
    echo "  → Building Core library..."
    cd src/Core
    make clean 2>/dev/null || true
    make -j$(nproc) || { echo "ERROR: Core build failed"; exit 1; }
    cd ../server
else
    echo "  → Core library exists, skipping..."
    cd src/server
fi

# LoginServerPackets
if [ ! -f "lib/libLoginServerPackets.a" ]; then
    echo "  → Building LoginServerPackets..."
    cd ../Core
    make clean 2>/dev/null || true
    make -j$(nproc) allloginserver || { echo "ERROR: LoginServerPackets build failed"; exit 1; }
    cd ../server
else
    echo "  → LoginServerPackets exists, skipping..."
fi

# Database libraries
if [ ! -f "lib/libDatabase.a" ]; then
    echo "  → Building database libraries..."
    cd database
    make clean 2>/dev/null || true
    make -j$(nproc) || { echo "ERROR: Database build failed"; exit 1; }
    cd ..
else
    echo "  → Database libraries exist, skipping..."
fi

# Loginserver
echo "  → Building loginserver..."
cd loginserver
make clean 2>/dev/null || true
make -j$(nproc) || { echo "ERROR: Loginserver build failed"; exit 1; }
cd ../../..

if [ ! -f "$BIN_DIR/loginserver" ]; then
    echo "ERROR: Loginserver binary not found after build"
    exit 1
fi

echo "  ✅ Loginserver built successfully"
echo ""

# Step 2: Copy to Docker
echo "[2/5] Copying binary to Docker context..."
mkdir -p "$SCRIPT_DIR/loginserver"
cp "$BIN_DIR/loginserver" "$SCRIPT_DIR/loginserver/" || { echo "ERROR: Copy failed"; exit 1; }
chmod +x "$SCRIPT_DIR/loginserver/loginserver"
echo "  ✅ Binary copied"
echo ""

# Step 3: Build Docker image
echo "[3/5] Building Docker image..."
cd "$SCRIPT_DIR"
docker compose build loginserver || { echo "ERROR: Docker build failed"; exit 1; }
echo "  ✅ Docker image built"
echo ""

# Step 4: Start services
echo "[4/5] Starting Docker services..."
docker compose up -d || { echo "ERROR: Failed to start services"; exit 1; }
echo "  ✅ Services started"
echo ""

# Step 5: Check status
echo "[5/5] Checking service status..."
sleep 3
docker compose ps

echo ""
echo "=========================================="
echo "✅ All done! Servers are running."
echo ""
echo "View logs:"
echo "  docker compose logs -f loginserver"
echo ""
echo "Test connection with client now!"
echo "=========================================="

