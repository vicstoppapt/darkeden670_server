#!/bin/bash
# Build script to run inside Docker container
# This is called by GitHub Actions

set -e  # Exit on error

echo "=========================================="
echo "DarkEden v670 - Docker Build"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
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

# Check we're in the right directory
# The script runs from /workspace/server/docker, so we need to go up one level
if [ ! -d "../dev-workstation" ]; then
    # Try absolute path from workspace root
    if [ -d "/workspace/server/dev-workstation" ]; then
        cd /workspace/server/dev-workstation
    else
        print_error "Cannot find dev-workstation directory"
        print_error "Current directory: $(pwd)"
        print_error "Looking for: ../dev-workstation or /workspace/server/dev-workstation"
        print_error "Contents: $(ls -la ..)"
        exit 1
    fi
else
    cd ../dev-workstation
fi

# Clean previous builds
print_status "Cleaning previous builds..."
make clean || true
rm -rf bin/*.o bin/*.a bin/loginserver bin/sharedserver bin/gameserver 2>/dev/null || true

# Get number of CPU cores
CORES=$(nproc)
print_status "Using $CORES parallel jobs"

# Build Core library first (required for all servers and contains glibc compatibility)
print_status "Building Core library..."
cd src/Core
if make -j$CORES 2>&1 | tee /tmp/core_build.log; then
    if [ -f "../../lib/libCore.a" ]; then
        print_status "✓ Core library built successfully"
    else
        print_error "✗ Core library build reported success but library not found"
        exit 1
    fi
else
    print_error "✗ Core library build failed"
    print_error "Last 50 lines of build log:"
    tail -50 /tmp/core_build.log || true
    exit 1
fi
cd ../server

# Build ServerCore library (required for servers)
print_status "Building ServerCore library..."
if make -j$CORES server 2>&1 | tee /tmp/servercore_build.log; then
    if [ -f "../../lib/libServerCore.a" ]; then
        print_status "✓ ServerCore library built successfully"
    else
        print_error "✗ ServerCore library build reported success but library not found"
        exit 1
    fi
else
    print_error "✗ ServerCore library build failed"
    print_error "Last 50 lines of build log:"
    tail -50 /tmp/servercore_build.log || true
    exit 1
fi

# Build database libraries (required for servers)
print_status "Building database libraries..."
cd database
if make -j$CORES 2>&1 | tee /tmp/database_build.log; then
    print_status "✓ Database libraries built successfully"
else
    print_error "✗ Database libraries build failed"
    print_error "Last 50 lines of build log:"
    tail -50 /tmp/database_build.log || true
    exit 1
fi
cd ..

# Build packet libraries (required for servers)
print_status "Building packet libraries..."
cd ../Core/Lpackets
if make -j$CORES allloginserver 2>&1 | tee /tmp/lpackets_build.log; then
    print_status "✓ LoginServerPackets built successfully"
else
    print_error "✗ LoginServerPackets build failed"
    tail -50 /tmp/lpackets_build.log || true
    exit 1
fi
cd ../Spackets
if make -j$CORES allsharedserver 2>&1 | tee /tmp/spackets_build.log; then
    print_status "✓ SharedServerPackets built successfully"
else
    print_error "✗ SharedServerPackets build failed"
    tail -50 /tmp/spackets_build.log || true
    exit 1
fi
cd ../Gpackets
if make -j$CORES allgameserver 2>&1 | tee /tmp/gpackets_build.log; then
    print_status "✓ GameServerPackets built successfully"
else
    print_error "✗ GameServerPackets build failed"
    tail -50 /tmp/gpackets_build.log || true
    exit 1
fi
cd ../../server

# Build loginserver
print_status "Building loginserver..."
cd loginserver
if make -j$CORES 2>&1 | tee /tmp/loginserver_build.log; then
    if [ -f "../../../bin/loginserver" ]; then
        print_status "✓ loginserver built successfully"
    else
        print_error "✗ loginserver build reported success but binary not found"
        exit 1
    fi
else
    print_error "✗ loginserver build failed"
    print_error "Last 50 lines of build log:"
    tail -50 /tmp/loginserver_build.log || true
    exit 1
fi
cd ..

# Build sharedserver
print_status "Building sharedserver..."
cd sharedserver
if make -j$CORES 2>&1 | tee /tmp/sharedserver_build.log; then
    if [ -f "../../../bin/sharedserver" ]; then
        print_status "✓ sharedserver built successfully"
    else
        print_error "✗ sharedserver build reported success but binary not found"
        exit 1
    fi
else
    print_error "✗ sharedserver build failed"
    print_error "Last 50 lines of build log:"
    tail -50 /tmp/sharedserver_build.log || true
    exit 1
fi
cd ..

# Build gameserver
print_status "Building gameserver..."
cd gameserver
if make -j$CORES 2>&1 | tee /tmp/gameserver_build.log; then
    if [ -f "../../../bin/gameserver" ]; then
        print_status "✓ gameserver built successfully"
    else
        print_error "✗ gameserver build reported success but binary not found"
        exit 1
    fi
else
    print_error "✗ gameserver build failed"
    print_error "Last 50 lines of build log:"
    tail -50 /tmp/gameserver_build.log || true
    exit 1
fi
cd ../../..

# Verify binaries
print_status "Verifying binaries..."
if [ -f "bin/loginserver" ] && [ -f "bin/sharedserver" ] && [ -f "bin/gameserver" ]; then
    print_status "✓ All binaries built successfully"
    echo ""
    ls -lh bin/loginserver bin/sharedserver bin/gameserver
    echo ""
    print_status "Binary sizes:"
    du -h bin/loginserver bin/sharedserver bin/gameserver
else
    print_error "✗ Some binaries are missing"
    print_error "Expected files:"
    ls -la bin/ || true
    exit 1
fi

print_status "Build complete!"

