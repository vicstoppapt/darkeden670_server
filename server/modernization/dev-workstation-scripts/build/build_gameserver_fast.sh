#!/bin/bash
# Fast incremental build script for Game Server (no clean)
# Usage: ./build_gameserver_fast.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SRC_DIR="$PROJECT_ROOT/src"
BIN_DIR="$PROJECT_ROOT/bin"
LIB_DIR="$PROJECT_ROOT/lib"

echo "=========================================="
echo "Fast Incremental Build - Game Server"
echo "=========================================="
echo ""

cd "$SRC_DIR"

# Build Core libraries (incremental - no clean)
echo "Building Core libraries (incremental)..."
cd Core
make -j16
if [ $? -ne 0 ]; then
    echo "ERROR: Core library build failed"
    exit 1
fi
cd ..

# Build GameServerPackets (incremental - no clean)
echo "Building GameServerPackets (incremental)..."
cd Core/Gpackets
make -j16 allgameserver
if [ $? -ne 0 ]; then
    echo "ERROR: GameServerPackets build failed"
    exit 1
fi
cd ../..

# Build gameserver (incremental - no clean)
echo "Building gameserver (incremental)..."
cd server/gameserver
make -j16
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

