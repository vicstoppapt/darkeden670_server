#!/bin/bash
# Build script for Login Server only
# Usage: ./build_loginserver.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SRC_DIR="$PROJECT_ROOT/src"
BIN_DIR="$PROJECT_ROOT/bin"
LIB_DIR="$PROJECT_ROOT/lib"

echo "=========================================="
echo "Building Login Server Only"
echo "=========================================="
echo ""

cd "$SRC_DIR"

# Build Core libraries first (required for loginserver)
echo "Building Core libraries..."
cd Core
make clean
make -j16
if [ $? -ne 0 ]; then
    echo "ERROR: Core library build failed"
    exit 1
fi
cd ..

# Build LoginServerPackets
echo "Building LoginServerPackets..."
cd Core/Lpackets
make clean
make -j16 allloginserver
if [ $? -ne 0 ]; then
    echo "ERROR: LoginServerPackets build failed"
    exit 1
fi
cd ../..

# Build loginserver
echo "Building loginserver..."
cd server/loginserver
make clean
make -j16
if [ $? -ne 0 ]; then
    echo "ERROR: loginserver build failed"
    exit 1
fi
cd ../../..

if [ -f "$BIN_DIR/loginserver" ]; then
    echo ""
    echo "=========================================="
    echo "SUCCESS: loginserver built!"
    echo "Location: $BIN_DIR/loginserver"
    ls -lh "$BIN_DIR/loginserver"
    echo "=========================================="
else
    echo ""
    echo "=========================================="
    echo "ERROR: loginserver binary not found"
    echo "=========================================="
    exit 1
fi

