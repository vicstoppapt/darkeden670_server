#!/bin/bash
# Start all DarkEden servers in correct order
# Usage: ./start_all_servers.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
BIN_DIR="$PROJECT_ROOT/bin"
LOG_DIR="$PROJECT_ROOT/log"
CONF_DIR="$PROJECT_ROOT/conf"

echo "=========================================="
echo "Starting DarkEden Servers"
echo "=========================================="

# Clean up any existing processes
pkill -f loginserver 2>/dev/null
pkill -f sharedserver 2>/dev/null
pkill -f gameserver 2>/dev/null
sleep 2

# Start Login Server
echo ""
echo "1. Starting Login Server..."
cd "$BIN_DIR"
./loginserver -f "$CONF_DIR/loginserver.conf" > "$LOG_DIR/loginserver.log" 2>&1 &
LOGIN_PID=$!
echo "   PID: $LOGIN_PID"
sleep 8

if ps -p $LOGIN_PID > /dev/null 2>&1; then
    echo "   ✓ Login Server is running"
else
    echo "   ✗ Login Server failed to start"
    tail -15 "$LOG_DIR/loginserver.log"
    exit 1
fi

# Start Shared Server
echo ""
echo "2. Starting Shared Server..."
./sharedserver -f "$CONF_DIR/sharedserver.conf" > "$LOG_DIR/sharedserver.log" 2>&1 &
SHARED_PID=$!
echo "   PID: $SHARED_PID"
sleep 8

if ps -p $SHARED_PID > /dev/null 2>&1; then
    echo "   ✓ Shared Server is running"
else
    echo "   ✗ Shared Server failed to start"
    tail -15 "$LOG_DIR/sharedserver.log"
    exit 1
fi

# Start Game Server
echo ""
echo "3. Starting Game Server..."
echo "   (This will take 30-60 seconds to initialize)"
./gameserver -f "$CONF_DIR/gameserver.conf" > "$LOG_DIR/gameserver.log" 2>&1 &
GAME_PID=$!
echo "   PID: $GAME_PID"
sleep 5

if ps -p $GAME_PID > /dev/null 2>&1; then
    echo "   ✓ Game Server is starting (initializing...)"
    echo "   Wait 30-60 seconds for full initialization"
else
    echo "   ✗ Game Server failed to start"
    tail -15 "$LOG_DIR/gameserver.log"
    exit 1
fi

echo ""
echo "=========================================="
echo "All servers started!"
echo "=========================================="
echo "Login Server PID: $LOGIN_PID"
echo "Shared Server PID: $SHARED_PID"
echo "Game Server PID: $GAME_PID"
echo ""
echo "Check status: $PROJECT_ROOT/scripts/diagnose/check_server_status.sh"
echo "View logs: tail -f $LOG_DIR/*.log"
echo ""

