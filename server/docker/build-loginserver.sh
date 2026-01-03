#!/bin/bash
# Build script for loginserver only
# This script builds only the loginserver binary and Docker image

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
echo "DarkEden v670 - Login Server Build Only"
echo "=========================================="

# Step 1: Build loginserver binary
print_step "Step 1: Building loginserver binary..."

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
    
    # Build LoginServerPackets (if needed)
    if [ ! -f "lib/libLoginServerPackets.a" ]; then
        print_status "Building LoginServerPackets library..."
        cd "$PROJECT_ROOT/server/dev-workstation/src/Core/Cpackets/LS"
        make clean || true
        make -j$(nproc) || print_error "LoginServerPackets library build failed"
        cd "$PROJECT_ROOT/server/dev-workstation"
    else
        print_status "LoginServerPackets library already built, skipping..."
    fi
    
    # Build database libraries (if needed)
    if [ ! -f "lib/libDatabase.a" ]; then
        print_status "Building database libraries..."
        cd "$PROJECT_ROOT/server/dev-workstation/src/server/database"
        make clean || true
        make -j$(nproc) || print_error "Database libraries build failed"
        cd "$PROJECT_ROOT/server/dev-workstation"
    else
        print_status "Database libraries already built, skipping..."
    fi
    
    # Build loginserver
    print_status "Building loginserver..."
    cd "$PROJECT_ROOT/server/dev-workstation/src/server/loginserver"
    make clean || true
    make -j$(nproc) || print_error "loginserver build failed"
    cd "$PROJECT_ROOT/server/dev-workstation" # Go back to dev-workstation root

    print_status "Loginserver binary built successfully in $BIN_DIR"
else
    print_error "This script is intended to run in WSL/Linux or a Docker build environment."
fi

# Step 2: Copy binary to Docker context directory
print_step "Step 2: Copying loginserver binary to Docker context..."

# Ensure target directory exists
mkdir -p "$SCRIPT_DIR/loginserver"

# Copy binary
cp "$BIN_DIR/loginserver" "$SCRIPT_DIR/loginserver/" || print_error "Failed to copy loginserver binary."

# Make binary executable
chmod +x "$SCRIPT_DIR/loginserver/loginserver"
print_status "Loginserver binary copied and made executable."

# Step 3: Build Docker runtime image
print_step "Step 3: Building Docker loginserver image..."
cd "$SCRIPT_DIR"
docker compose build --no-cache loginserver || print_error "Docker loginserver image build failed."
print_status "Docker loginserver image built successfully."

print_step "Step 4: Verifying Docker image..."
if docker images | grep -q "docker-loginserver"; then
    print_status "Docker loginserver image verified."
else
    print_error "Docker loginserver image not found after build."
fi

echo -e "\n${GREEN}=========================================="
echo "✅ Loginserver build complete!"
echo "You can now start the loginserver using: docker compose up loginserver"
echo "==========================================${NC}"

