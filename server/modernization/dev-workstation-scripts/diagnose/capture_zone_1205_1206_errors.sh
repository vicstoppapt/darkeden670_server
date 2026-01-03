#!/bin/bash
# Capture full error output for zones 1205 and 1206

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BIN_DIR="$PROJECT_ROOT/bin"
CONF_FILE="$PROJECT_ROOT/conf/gameserver.conf"
OUTPUT_FILE="/tmp/zone_1205_1206_full.log"

echo "Stopping existing server..."
pkill -9 gameserver 2>/dev/null
sleep 2

echo "Starting server and capturing ALL output for zones 1205/1206..."
echo "Output will be saved to: $OUTPUT_FILE"
echo ""

cd "$BIN_DIR"
timeout 120 ./gameserver -f "$CONF_FILE" > "$OUTPUT_FILE" 2>&1 &
SERVER_PID=$!

echo "Server PID: $SERVER_PID"
echo "Waiting for zones to initialize..."
sleep 45

echo ""
echo "Extracting zone 1205/1206 relevant output:"
echo "=========================================="
grep -A 30 "\[1205\]th ZONE INITIALIZATION" "$OUTPUT_FILE" | head -40
echo ""
grep -A 30 "\[1206\]th ZONE INITIALIZATION" "$OUTPUT_FILE" | head -40
echo ""

echo "Any SUCCESS messages:"
grep "ZONE INITIALIZATION SUCCESS.*120[56]" "$OUTPUT_FILE" || echo "None found"
echo ""

echo "Full log saved to: $OUTPUT_FILE"
echo "To view: cat $OUTPUT_FILE | grep -A 30 '\[120[56]\]'"

pkill -9 gameserver 2>/dev/null

