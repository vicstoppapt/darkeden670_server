#!/bin/bash
# Build script for gameserver only
# This script builds only the gameserver binary and Docker image

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"
DEV_WORKSTATION_DIR="$PROJECT_ROOT/server/dev-workstation"
BIN_DIR="$DEV_WORKSTATION_DIR/bin"

# Colors for better output
BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

print_step() {
    echo -e "\n${BLUE}[STEP]${NC} $1"
}

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
    exit 1
}

echo "=========================================="
echo "DarkEden v670 - Gameserver Build Only"
echo "=========================================="

# Step 1: Build gameserver binary
print_step "Step 1: Building gameserver binary..."

# Check if we can build locally (WSL/Linux) or need Docker
if command -v g++ >/dev/null 2>&1 && [ -d "$PROJECT_ROOT/server/dev-workstation/src" ]; then
    print_status "Building locally (WSL/Linux detected)..."
    cd "$PROJECT_ROOT/server/dev-workstation"
    
    # Build Core library first (if needed)
    if [ ! -f "lib/libCore.a" ]; then
        print_status "Building Core library..."
        cd src/Core
        make clean || true
        make -j16 || print_error "Core library build failed"
        cd ../server
    else
        print_status "Core library already built, skipping..."
        cd src/server
    fi
    
    # Build ServerCore library (if needed)
    if [ ! -f "../../lib/libServerCore.a" ]; then
        print_status "Building ServerCore library..."
        cd ServerCore
        make clean || true
        make -j16 || print_error "ServerCore library build failed"
        cd ..
    else
        print_status "ServerCore library already built, skipping..."
    fi
    
    # Build database libraries (if needed)
    if [ ! -f "../../lib/libDatabase.a" ]; then
        print_status "Building database libraries..."
        cd database
        make clean || true
        make -j16 || print_error "Database libraries build failed"
        cd ..
    else
        print_status "Database libraries already built, skipping..."
    fi
    
    # Build Gpackets library (required for gameserver)
    print_status "Building Gpackets library..."
    cd ../Core/Gpackets
    make clean || true
    make allgameserver -j16 || print_error "Gpackets library build failed"
    cd ../../server
    
    # Build Cpackets library (required for gameserver)
    print_status "Building Cpackets library..."
    cd ../Core/Cpackets
    make clean || true
    make allgameserver -j16 || print_error "Cpackets library build failed"
    cd ../../server
    
    # Build Spackets library (required for gameserver - SharedServerPackets)
    print_status "Building Spackets library..."
    cd ../Core/Spackets
    make clean || true
    make allgameserver -j16 || print_error "Spackets library build failed"
    cd ../../server
    
    # Build Lpackets library (required for gameserver)
    print_status "Building Lpackets library..."
    cd ../Core/Lpackets
    make clean || true
    make allgameserver -j16 || print_error "Lpackets library build failed"
    cd ../../server
    
    # Build gameserver
    print_status "Building gameserver..."
    cd gameserver
    make clean || true
    make -j16 || print_error "gameserver build failed"
    cd ../../.. # Go back to $PROJECT_ROOT/server/docker

    print_status "Gameserver binary built successfully in $BIN_DIR"
else
    print_error "This script is intended to run in WSL/Linux or a Docker build environment."
fi

# Step 2: Copy binary to Docker context directory
print_step "Step 2: Copying gameserver binary to Docker context..."

# Ensure target directory exists
mkdir -p "$SCRIPT_DIR/gameserver"

# Copy binary
cp "$BIN_DIR/gameserver" "$SCRIPT_DIR/gameserver/" || print_error "Failed to copy gameserver binary."

# Make binary executable
chmod +x "$SCRIPT_DIR/gameserver/gameserver"
print_status "Gameserver binary copied and made executable."

# Step 3: Build Docker runtime image
print_step "Step 3: Building Docker gameserver image..."
cd "$SCRIPT_DIR"
docker compose build --no-cache gameserver || print_error "Docker gameserver image build failed."
print_status "Docker gameserver image built successfully."

print_step "Step 4: Verifying Docker image..."
if docker images | grep -q "docker-gameserver"; then
    print_status "Docker gameserver image verified."
else
    print_error "Docker gameserver image not found after build."
fi

echo -e "\n${GREEN}=========================================="
echo "✅ Gameserver build complete!"
echo "You can now start the gameserver using: docker compose up gameserver"
echo "==========================================${NC}"

