#!/bin/bash
# Build script for Game Server only
# Usage: ./build_gameserver.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SRC_DIR="$PROJECT_ROOT/src"
BIN_DIR="$PROJECT_ROOT/bin"
LIB_DIR="$PROJECT_ROOT/lib"

echo "=========================================="
echo "Building Game Server Only"
echo "=========================================="
echo ""

cd "$SRC_DIR"

# Build Core libraries first (required for gameserver)
echo "Building Core libraries..."
cd Core
make clean
make
if [ $? -ne 0 ]; then
    echo "ERROR: Core library build failed"
    exit 1
fi
cd ..

# Build GameServerPackets
echo "Building GameServerPackets..."
cd Core/Gpackets
make clean
make allgameserver
if [ $? -ne 0 ]; then
    echo "ERROR: GameServerPackets build failed"
    exit 1
fi
cd ../..

# Build gameserver
echo "Building gameserver..."
cd server/gameserver
make clean
make
if [ $? -ne 0 ]; then
    echo "ERROR: gameserver build failed"
    exit 1
fi
cd ../../..

if [ -f "$BIN_DIR/gameserver" ]; then
    echo ""
    echo "=========================================="
    echo "SUCCESS: gameserver built!"
    echo "Location: $BIN_DIR/gameserver"
    ls -lh "$BIN_DIR/gameserver"
    echo "=========================================="
else
    echo ""
    echo "=========================================="
    echo "ERROR: gameserver binary not found"
    echo "=========================================="
    exit 1
fi

