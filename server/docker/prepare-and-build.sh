#!/bin/bash
# Complete build and prepare script for DarkEden Docker
# This script:
# 1. Builds all server binaries
# 2. Copies them to Docker directories
# 3. Builds Docker images
# After this, you can just run: docker compose up

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"

echo "=========================================="
echo "DarkEden v670 - Complete Build & Prepare"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_step() {
    echo -e "${BLUE}[STEP]${NC} $1"
}

# Step 1: Build binaries
print_step "Step 1: Building server binaries..."

# Check if we can build locally (WSL/Linux) or need Docker
if command -v g++ >/dev/null 2>&1 && [ -d "$PROJECT_ROOT/server/dev-workstation/src" ]; then
    print_status "Building locally (WSL/Linux detected)..."
    cd "$PROJECT_ROOT/server/dev-workstation"
    
    # Build Core library first
    print_status "Building Core library..."
    cd src/Core
    make clean || true
    make -j$(nproc) || {
        print_error "Core library build failed"
        exit 1
    }
    cd ../server
    
    # Build ServerCore library (using 'make server' target)
    print_status "Building ServerCore library..."
    make clean || true
    make -j$(nproc) server || {
        print_error "ServerCore library build failed"
        exit 1
    }
    
    # Build database libraries (required for servers)
    print_status "Building database libraries..."
    cd database
    make clean || true
    make -j$(nproc) || {
        print_error "Database libraries build failed"
        exit 1
    }
    cd ..
    
    # Build loginserver
    print_status "Building loginserver..."
    cd loginserver
    make clean || true
    make -j$(nproc) || {
        print_error "loginserver build failed"
        exit 1
    }
    cd ..
    
    # Build sharedserver
    print_status "Building sharedserver..."
    cd sharedserver
    make clean || true
    make -j$(nproc) || {
        print_error "sharedserver build failed"
        exit 1
    }
    cd ..
    
    # Build gameserver
    print_status "Building gameserver..."
    cd gameserver
    make clean || true
    make -j$(nproc) || {
        print_error "gameserver build failed"
        exit 1
    }
    cd ../../..
else
    print_status "Using Docker-based build (no local compiler or source not found)..."
    bash "$SCRIPT_DIR/build-with-docker.sh"
fi

# Verify binaries exist
BIN_DIR="$PROJECT_ROOT/server/dev-workstation/bin"
if [ ! -f "$BIN_DIR/loginserver" ] || [ ! -f "$BIN_DIR/sharedserver" ] || [ ! -f "$BIN_DIR/gameserver" ]; then
    print_error "One or more binaries are missing!"
    print_error "Expected:"
    print_error "  - $BIN_DIR/loginserver"
    print_error "  - $BIN_DIR/sharedserver"
    print_error "  - $BIN_DIR/gameserver"
    exit 1
fi

print_status "✓ All binaries built successfully"
ls -lh "$BIN_DIR"/{loginserver,sharedserver,gameserver}

# Step 2: Copy binaries to Docker directories
print_step "Step 2: Copying binaries to Docker directories..."

print_status "Copying loginserver..."
cp "$BIN_DIR/loginserver" "$SCRIPT_DIR/loginserver/" || {
    print_error "Failed to copy loginserver"
    exit 1
}
chmod +x "$SCRIPT_DIR/loginserver/loginserver"

print_status "Copying sharedserver..."
cp "$BIN_DIR/sharedserver" "$SCRIPT_DIR/sharedserver/" || {
    print_error "Failed to copy sharedserver"
    exit 1
}
chmod +x "$SCRIPT_DIR/sharedserver/sharedserver"

print_status "Copying gameserver..."
cp "$BIN_DIR/gameserver" "$SCRIPT_DIR/gameserver/" || {
    print_error "Failed to copy gameserver"
    exit 1
}
chmod +x "$SCRIPT_DIR/gameserver/gameserver"

print_status "✓ All binaries copied to Docker directories"

# Step 3: Build Docker images
print_step "Step 3: Building Docker images..."
cd "$SCRIPT_DIR"

print_status "Building Docker images (this may take a few minutes)..."
docker compose build --no-cache loginserver sharedserver gameserver || {
    print_error "Docker image build failed"
    exit 1
}

print_status "✓ All Docker images built successfully"

# Summary
echo ""
echo "=========================================="
echo "✓ Build Complete!"
echo "=========================================="
echo ""
echo "Binaries built and Docker images ready."
echo ""
echo "To start the servers, run:"
echo "  cd $SCRIPT_DIR"
echo "  docker compose up"
echo ""
echo "Or to run in detached mode:"
echo "  docker compose up -d"
echo ""
echo "To view logs:"
echo "  docker compose logs -f"
echo ""

