#!/bin/bash
# Build script for sharedserver only
# This script builds only the sharedserver binary and Docker image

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
echo "DarkEden v670 - Shared Server Build Only"
echo "=========================================="

# Step 1: Build sharedserver binary
print_step "Step 1: Building sharedserver binary..."

# Check if we can build locally (WSL/Linux) or need Docker
if command -v g++ >/dev/null 2>&1 && [ -d "$PROJECT_ROOT/server/dev-workstation/src" ]; then
    print_status "Building locally (WSL/Linux detected)..."
    cd "$PROJECT_ROOT/server/dev-workstation"
    
    # Build Core library first (if needed)
    if [ ! -f "lib/libCore.a" ]; then
        print_status "Building Core library..."
        cd src/Core
        make clean || true
        make -j$(nproc) || print_error "Core library build failed"
        cd ../server
    else
        print_status "Core library already built, skipping..."
        cd src/server
    fi
    
    # Build SharedServerPackets (if needed)
    if [ ! -f "lib/libSharedServerPackets.a" ]; then
        print_status "Building SharedServerPackets library..."
        cd src/Core
        make clean || true
        make -j$(nproc) allsharedserver || print_error "SharedServerPackets library build failed"
        cd ../server
    else
        print_status "SharedServerPackets library already built, skipping..."
    fi
    
    # Build database libraries (if needed)
    if [ ! -f "lib/libDatabase.a" ]; then
        print_status "Building database libraries..."
        cd src/server/database
        make clean || true
        make -j$(nproc) || print_error "Database libraries build failed"
        cd ../..
    else
        print_status "Database libraries already built, skipping..."
    fi
    
    # Build sharedserver
    print_status "Building sharedserver..."
    cd src/server/sharedserver
    make clean || true
    make -j$(nproc) || print_error "sharedserver build failed"
    cd ../../.. # Go back to $PROJECT_ROOT/server/docker

    print_status "Sharedserver binary built successfully in $BIN_DIR"
else
    print_error "This script is intended to run in WSL/Linux or a Docker build environment."
fi

# Step 2: Copy binary to Docker context directory
print_step "Step 2: Copying sharedserver binary to Docker context..."

# Ensure target directory exists
mkdir -p "$SCRIPT_DIR/sharedserver"

# Copy binary
cp "$BIN_DIR/sharedserver" "$SCRIPT_DIR/sharedserver/" || print_error "Failed to copy sharedserver binary."

# Make binary executable
chmod +x "$SCRIPT_DIR/sharedserver/sharedserver"
print_status "Sharedserver binary copied and made executable."

# Step 3: Build Docker runtime image
print_step "Step 3: Building Docker sharedserver image..."
cd "$SCRIPT_DIR"
docker compose build --no-cache sharedserver || print_error "Docker sharedserver image build failed."
print_status "Docker sharedserver image built successfully."

print_step "Step 4: Verifying Docker image..."
if docker images | grep -q "docker-sharedserver"; then
    print_status "Docker sharedserver image verified."
else
    print_error "Docker sharedserver image not found after build."
fi

echo -e "\n${GREEN}=========================================="
echo "✅ Sharedserver build complete!"
echo "You can now start the sharedserver using: docker compose up sharedserver"
echo "==========================================${NC}"

