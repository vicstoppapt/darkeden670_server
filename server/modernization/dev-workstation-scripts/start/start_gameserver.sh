#!/bin/bash
# DarkEden v670 - Game Server Startup Script
# Usage: ./start_gameserver.sh [config_file]
# Note: Start loginserver and sharedserver first!

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
BIN_DIR="$PROJECT_ROOT/bin"
LOG_DIR="$PROJECT_ROOT/log"
CONF_DIR="$PROJECT_ROOT/conf"

# Default config file
CONF_FILE="${1:-$CONF_DIR/gameserver.conf}"

# Check if binary exists
if [ ! -f "$BIN_DIR/gameserver" ]; then
    echo "ERROR: gameserver binary not found at $BIN_DIR/gameserver"
    echo "Please build the server first: cd src/server/gameserver && make"
    exit 1
fi

# Check if config file exists
if [ ! -f "$CONF_FILE" ]; then
    echo "WARNING: Config file not found: $CONF_FILE"
    echo "Starting without config file (will use defaults or fail)"
    CONF_ARG=""
else
    CONF_ARG="-f $CONF_FILE"
fi

# Create log directory if it doesn't exist
mkdir -p "$LOG_DIR"

# Check if already running
if pgrep -f "gameserver" > /dev/null; then
    echo "WARNING: gameserver appears to be already running!"
    echo "PID: $(pgrep -f 'gameserver')"
    read -p "Kill existing process and start new one? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        pkill -f "gameserver"
        sleep 2
    else
        echo "Aborted."
        exit 1
    fi
fi

# Start the server
echo "=========================================="
echo "Starting DarkEden Game Server"
echo "=========================================="
echo "Binary: $BIN_DIR/gameserver"
echo "Config: $CONF_FILE"
echo "Log Dir: $LOG_DIR"
echo "=========================================="

cd "$BIN_DIR"
./gameserver $CONF_ARG > "$LOG_DIR/gameserver.log" 2>&1 &
SERVER_PID=$!

# Wait a moment to see if it starts
sleep 2

# Check if process is still running
if ps -p $SERVER_PID > /dev/null; then
    echo "✓ Game Server started successfully!"
    echo "  PID: $SERVER_PID"
    echo "  Log: $LOG_DIR/gameserver.log"
    echo ""
    echo "To stop: pkill -f gameserver"
    echo "To view logs: tail -f $LOG_DIR/gameserver.log"
else
    echo "✗ Game Server failed to start!"
    echo "Check logs: $LOG_DIR/gameserver.log"
    exit 1
fi

