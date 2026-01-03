#!/bin/bash
# Test zones 1205 and 1206 loading with full error output

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BIN_DIR="$PROJECT_ROOT/bin"
CONF_FILE="$PROJECT_ROOT/conf/gameserver.conf"
LOG_FILE="/tmp/test_zones_1205_1206.log"

echo "=========================================="
echo "Testing Zones 1205 and 1206 Loading"
echo "=========================================="
echo ""

# Stop any existing server
echo "1. Stopping any existing gameserver..."
pkill -9 gameserver 2>/dev/null
sleep 2

# Clear log
> "$LOG_FILE"

echo "2. Starting gameserver and capturing output..."
echo "   (Will run for 90 seconds or until zones 1205/1206 are processed)"
echo ""

# Start server in background and capture output
cd "$BIN_DIR"
./gameserver -f "$CONF_FILE" > "$LOG_FILE" 2>&1 &
SERVER_PID=$!

echo "   Server PID: $SERVER_PID"
echo "   Log file: $LOG_FILE"
echo ""

# Wait for zones 1205/1206 to appear in log
echo "3. Waiting for zones 1205/1206 initialization..."
MAX_WAIT=90
ELAPSED=0
ZONE_1205_SEEN=false
ZONE_1206_SEEN=false

while [ $ELAPSED -lt $MAX_WAIT ]; do
    sleep 2
    ELAPSED=$((ELAPSED + 2))
    
    # Check for zone 1205
    if grep -q "\[1205\]th ZONE INITIALIZATION" "$LOG_FILE" 2>/dev/null; then
        ZONE_1205_SEEN=true
    fi
    
    # Check for zone 1206
    if grep -q "\[1206\]th ZONE INITIALIZATION" "$LOG_FILE" 2>/dev/null; then
        ZONE_1206_SEEN=true
    fi
    
    # If both seen, wait a bit more for error messages
    if [ "$ZONE_1205_SEEN" = true ] && [ "$ZONE_1206_SEEN" = true ]; then
        sleep 5
        break
    fi
    
    # Show progress
    if [ $((ELAPSED % 10)) -eq 0 ]; then
        echo "   Waiting... (${ELAPSED}s elapsed)"
    fi
done

echo ""
echo "4. Stopping server..."
kill $SERVER_PID 2>/dev/null
wait $SERVER_PID 2>/dev/null
sleep 1

echo ""
echo "=========================================="
echo "Zone 1205 Initialization:"
echo "=========================================="
grep -A 20 "\[1205\]th ZONE INITIALIZATION" "$LOG_FILE" | head -30
echo ""

echo "=========================================="
echo "Zone 1206 Initialization:"
echo "=========================================="
grep -A 20 "\[1206\]th ZONE INITIALIZATION" "$LOG_FILE" | head -30
echo ""

echo "=========================================="
echo "Any Errors for Zones 1205/1206:"
echo "=========================================="
grep -iE "(1205|1206).*error|error.*(1205|1206)|file does not exist.*(1205|1206|castle_pentanus|castle_hexserius)" "$LOG_FILE" | tail -10
echo ""

echo "=========================================="
echo "Success Messages:"
echo "=========================================="
grep -E "\[1205\]th ZONE INITIALIZATION SUCCESS|\[1206\]th ZONE INITIALIZATION SUCCESS" "$LOG_FILE" || echo "No SUCCESS messages found"
echo ""

echo "=========================================="
echo "Full log saved to: $LOG_FILE"
echo "=========================================="

