#!/bin/bash
# Script to cleanly stop all servers and start gameserver manually
# This ensures no port conflicts

cd "$(dirname "${BASH_SOURCE[0]}")/../.."

echo "=========================================="
echo "Clean Start: Game Server Only"
echo "=========================================="
echo ""

# Step 1: Kill all server processes
echo "1. Stopping all server processes..."
pkill -9 loginserver 2>/dev/null
pkill -9 sharedserver 2>/dev/null
pkill -9 gameserver 2>/dev/null
sleep 2

# Step 2: Verify processes are stopped
REMAINING=$(pgrep -f 'loginserver|sharedserver|gameserver' | wc -l)
if [ "$REMAINING" -gt 0 ]; then
    echo "⚠️  Warning: Some processes still running. Force killing..."
    pgrep -f 'loginserver|sharedserver|gameserver' | xargs -r kill -9 2>/dev/null
    sleep 1
fi

REMAINING=$(pgrep -f 'loginserver|sharedserver|gameserver' | wc -l)
if [ "$REMAINING" -eq 0 ]; then
    echo "✓ All server processes stopped"
else
    echo "✗ Failed to stop all processes (remaining: $REMAINING)"
    exit 1
fi
echo ""

# Step 3: Verify ports are free
echo "2. Checking ports..."
PORTS_FREE=true
for port in 9997 9998 9999 9977; do
    if netstat -tuln 2>/dev/null | grep -q ":$port " || ss -tuln 2>/dev/null | grep -q ":$port "; then
        echo "  ✗ Port $port is IN USE"
        PORTS_FREE=false
    else
        echo "  ✓ Port $port is FREE"
    fi
done
echo ""

if [ "$PORTS_FREE" != "true" ]; then
    echo "⚠️  Warning: Some ports are still in use. Server may fail to bind."
    read -p "Continue anyway? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Step 4: Clear old log file
echo "3. Clearing log file..."
> log/gameserver_manual.log
echo "✓ Log file cleared"
echo ""

# Step 5: Start gameserver manually
echo "4. Starting gameserver manually..."
echo "   Binary: bin/gameserver"
echo "   Config: conf/gameserver.conf"
echo "   Log: log/gameserver_manual.log"
echo ""
echo "=========================================="
echo "Starting server (press Ctrl+C to stop)..."
echo "=========================================="
echo ""

cd bin
./gameserver -f ../conf/gameserver.conf

