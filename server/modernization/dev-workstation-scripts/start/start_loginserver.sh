#!/bin/bash
# DarkEden v670 - Login Server Startup Script
# Usage: ./start_loginserver.sh [config_file]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
BIN_DIR="$PROJECT_ROOT/bin"
LOG_DIR="$PROJECT_ROOT/log"
CONF_DIR="$PROJECT_ROOT/conf"

# Default config file
CONF_FILE="${1:-$CONF_DIR/loginserver.conf}"

# Check if binary exists
if [ ! -f "$BIN_DIR/loginserver" ]; then
    echo "ERROR: loginserver binary not found at $BIN_DIR/loginserver"
    echo "Please build the server first: cd src/server/loginserver && make"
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
if pgrep -f "loginserver" > /dev/null; then
    echo "WARNING: loginserver appears to be already running!"
    echo "PID: $(pgrep -f 'loginserver')"
    read -p "Kill existing process and start new one? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        pkill -f "loginserver"
        sleep 2
    else
        echo "Aborted."
        exit 1
    fi
fi

# Start the server
echo "=========================================="
echo "Starting DarkEden Login Server"
echo "=========================================="
echo "Binary: $BIN_DIR/loginserver"
echo "Config: $CONF_FILE"
echo "Log Dir: $LOG_DIR"
echo "=========================================="

cd "$BIN_DIR"
./loginserver $CONF_ARG > "$LOG_DIR/loginserver.log" 2>&1 &
SERVER_PID=$!

# Wait a moment to see if it starts
sleep 2

# Check if process is still running
if ps -p $SERVER_PID > /dev/null; then
    echo "✓ Login Server started successfully!"
    echo "  PID: $SERVER_PID"
    echo "  Log: $LOG_DIR/loginserver.log"
    echo ""
    echo "To stop: pkill -f loginserver"
    echo "To view logs: tail -f $LOG_DIR/loginserver.log"
else
    echo "✗ Login Server failed to start!"
    echo "Check logs: $LOG_DIR/loginserver.log"
    exit 1
fi

