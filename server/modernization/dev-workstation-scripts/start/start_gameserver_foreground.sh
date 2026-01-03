#!/bin/bash
# Start gameserver in foreground to see output
# Usage: ./start_gameserver_foreground.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
BIN_DIR="$PROJECT_ROOT/bin"
CONF_DIR="$PROJECT_ROOT/conf"
CONF_FILE="$CONF_DIR/gameserver.conf"

echo "=========================================="
echo "Starting Gameserver in Foreground"
echo "=========================================="
echo "Binary: $BIN_DIR/gameserver"
echo "Config: $CONF_FILE"
echo "=========================================="
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

# Verify binary exists
if [ ! -f "$BIN_DIR/gameserver" ]; then
    echo "ERROR: gameserver binary not found at $BIN_DIR/gameserver"
    exit 1
fi

# Verify config exists
if [ ! -f "$CONF_FILE" ]; then
    echo "ERROR: Config file not found: $CONF_FILE"
    exit 1
fi

# Stop any existing gameserver
echo "Stopping any existing gameserver processes..."
pkill -9 gameserver 2>/dev/null
sleep 2

# Change to bin directory and run in foreground
cd "$BIN_DIR"
exec ./gameserver -f "$CONF_FILE"

