#!/bin/bash
# Capture server output to file for analysis
# Usage: ./capture_server_output.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
BIN_DIR="$PROJECT_ROOT/bin"
CONF_DIR="$PROJECT_ROOT/conf"
CONF_FILE="$CONF_DIR/gameserver.conf"
OUTPUT_FILE="$PROJECT_ROOT/logs/gameserver_console_$(date +%Y%m%d_%H%M%S).log"

echo "=========================================="
echo "Capturing Gameserver Console Output"
echo "=========================================="
echo "Binary: $BIN_DIR/gameserver"
echo "Config: $CONF_FILE"
echo "Output: $OUTPUT_FILE"
echo "=========================================="
echo ""

# Stop any existing gameserver
echo "Stopping any existing gameserver processes..."
pkill -9 gameserver 2>/dev/null
sleep 2

# Create logs directory if it doesn't exist
mkdir -p "$PROJECT_ROOT/logs"

# Start server and capture output
cd "$BIN_DIR"
echo "Starting server... (output will be saved to $OUTPUT_FILE)"
echo "Press Ctrl+C to stop"
echo ""

./gameserver -f "$CONF_FILE" 2>&1 | tee "$OUTPUT_FILE"

echo ""
echo "Server stopped. Output saved to: $OUTPUT_FILE"

