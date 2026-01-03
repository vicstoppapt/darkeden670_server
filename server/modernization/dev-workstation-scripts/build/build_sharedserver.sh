#!/bin/bash
# Build script for Shared Server only
# Usage: ./build_sharedserver.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SRC_DIR="$PROJECT_ROOT/src"
BIN_DIR="$PROJECT_ROOT/bin"
LIB_DIR="$PROJECT_ROOT/lib"

echo "=========================================="
echo "Building Shared Server Only"
echo "=========================================="
echo ""

cd "$SRC_DIR"

# Build Core libraries first (required for sharedserver)
echo "Building Core libraries..."
cd Core
make clean
make -j16
if [ $? -ne 0 ]; then
    echo "ERROR: Core library build failed"
    exit 1
fi
cd ..

# Build SharedServerPackets
echo "Building SharedServerPackets..."
cd Core/Spackets
make clean
make -j16 allsharedserver
if [ $? -ne 0 ]; then
    echo "ERROR: SharedServerPackets build failed"
    exit 1
fi
cd ../..

# Build sharedserver
echo "Building sharedserver..."
cd server/sharedserver
make clean
make -j16
if [ $? -ne 0 ]; then
    echo "ERROR: sharedserver build failed"
    exit 1
fi
cd ../../..

if [ -f "$BIN_DIR/sharedserver" ]; then
    echo ""
    echo "=========================================="
    echo "SUCCESS: sharedserver built!"
    echo "Location: $BIN_DIR/sharedserver"
    ls -lh "$BIN_DIR/sharedserver"
    echo "=========================================="
else
    echo ""
    echo "=========================================="
    echo "ERROR: sharedserver binary not found"
    echo "=========================================="
    exit 1
fi

