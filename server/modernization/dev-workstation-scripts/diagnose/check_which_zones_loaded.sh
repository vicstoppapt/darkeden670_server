#!/bin/bash
# Check which zones actually loaded by examining the log for initialization messages

PROJECT_ROOT="/mnt/c/games/DarkEdenv670/server/dev-workstation"
LOG_FILE="$PROJECT_ROOT/log/gameserver.log"

echo "=========================================="
echo "Checking Which Zones Actually Loaded"
echo "=========================================="
echo ""

if [ ! -f "$LOG_FILE" ]; then
    echo "✗ Log file not found: $LOG_FILE"
    echo ""
    echo "If you're running the server manually, zone initialization messages"
    echo "will appear in your console, not necessarily in the log file."
    echo ""
    echo "Look for lines like:"
    echo "  @@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@"
    echo "  @@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION SUCCESS @@@@@@@@@@@@@@@"
    exit 1
fi

echo "Checking log file: $LOG_FILE"
echo ""

# Count total zone initializations
TOTAL_START=$(grep -c "ZONE INITIALIZATION START" "$LOG_FILE" 2>/dev/null || echo "0")
TOTAL_SUCCESS=$(grep -c "ZONE INITIALIZATION SUCCESS" "$LOG_FILE" 2>/dev/null || echo "0")

echo "Total zones that started initialization: $TOTAL_START"
echo "Total zones that succeeded: $TOTAL_SUCCESS"
echo ""

# Check specifically for zones 1205 and 1206
echo "Checking for zones 1205 and 1206:"
ZONE_1205_START=$(grep -c "1205.*ZONE INITIALIZATION START" "$LOG_FILE" 2>/dev/null || echo "0")
ZONE_1205_SUCCESS=$(grep -c "1205.*ZONE INITIALIZATION SUCCESS" "$LOG_FILE" 2>/dev/null || echo "0")
ZONE_1206_START=$(grep -c "1206.*ZONE INITIALIZATION START" "$LOG_FILE" 2>/dev/null || echo "0")
ZONE_1206_SUCCESS=$(grep -c "1206.*ZONE INITIALIZATION SUCCESS" "$LOG_FILE" 2>/dev/null || echo "0")

if [ "$ZONE_1205_START" -gt 0 ]; then
    echo "  ✓ Zone 1205: Initialization started"
    if [ "$ZONE_1205_SUCCESS" -gt 0 ]; then
        echo "    ✓ Zone 1205: Initialization SUCCESS"
    else
        echo "    ✗ Zone 1205: Initialization started but did NOT succeed"
        echo "    Checking for errors..."
        grep -A 5 "1205.*ZONE INITIALIZATION START" "$LOG_FILE" | tail -10
    fi
else
    echo "  ✗ Zone 1205: Never attempted to initialize"
fi

if [ "$ZONE_1206_START" -gt 0 ]; then
    echo "  ✓ Zone 1206: Initialization started"
    if [ "$ZONE_1206_SUCCESS" -gt 0 ]; then
        echo "    ✓ Zone 1206: Initialization SUCCESS"
    else
        echo "    ✗ Zone 1206: Initialization started but did NOT succeed"
        echo "    Checking for errors..."
        grep -A 5 "1206.*ZONE INITIALIZATION START" "$LOG_FILE" | tail -10
    fi
else
    echo "  ✗ Zone 1206: Never attempted to initialize"
fi

echo ""
echo "=========================================="
echo "Summary:"
echo "=========================================="
echo "If zones 1205/1206 never attempted to initialize, the issue is likely:"
echo "  1. ZoneGroupID 2 not being loaded"
echo "  2. Zones 1205/1206 not in the database query results"
echo "  3. Server using a different database or configuration"
echo ""
echo "If you're running the server manually, check your console output"
echo "for zone initialization messages - they won't necessarily be in the log file."
echo ""

