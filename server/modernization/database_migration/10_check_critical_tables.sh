#!/bin/bash
# Script to check critical tables required for server operation
# Run this on WSL after migration

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "Checking critical tables..."
echo "=========================================="

# List of critical InfoManager tables
# Note: ItemInfo is a C++ class, not a database table
CRITICAL_TABLES=(
    "SwordInfo" "TrouserInfo" "SerumInfo" "VampireETCInfo" "SweeperBonusInfo"
    "ZoneInfo" "ZoneGroupInfo" "MonsterInfo"
    "OptionInfo" "EventGiftBoxInfo" "EventBlitzRewardItemInfo"
    "CastleInfo" "WorldDBInfo"
)

MISSING=()
EMPTY=()
OK=()

for TABLE in "${CRITICAL_TABLES[@]}"; do
    # Check if table exists
    EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
        SELECT COUNT(*) FROM information_schema.TABLES 
        WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE';
    " -N 2>/dev/null || echo "0")
    
    if [ "$EXISTS" = "0" ]; then
        MISSING+=("$TABLE")
        echo "✗ $TABLE: MISSING"
    else
        # Check row count
        ROW_COUNT=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
            SELECT COUNT(*) FROM $TABLE;
        " -N 2>/dev/null || echo "ERROR")
        
        if [ "$ROW_COUNT" = "0" ] || [ "$ROW_COUNT" = "ERROR" ]; then
            EMPTY+=("$TABLE")
            echo "⚠️  $TABLE: EXISTS but EMPTY (rows: $ROW_COUNT)"
        else
            OK+=("$TABLE")
            echo "✓ $TABLE: OK ($ROW_COUNT rows)"
        fi
    fi
done

echo ""
echo "=========================================="
echo "Summary:"
echo "  ✓ OK: ${#OK[@]} tables"
echo "  ⚠️  Empty: ${#EMPTY[@]} tables"
echo "  ✗ Missing: ${#MISSING[@]} tables"

if [ ${#MISSING[@]} -gt 0 ]; then
    echo ""
    echo "MISSING TABLES (server will fail without these):"
    for TABLE in "${MISSING[@]}"; do
        echo "  - $TABLE"
    done
fi

if [ ${#EMPTY[@]} -gt 0 ]; then
    echo ""
    echo "EMPTY TABLES (server may have issues):"
    for TABLE in "${EMPTY[@]}"; do
        echo "  - $TABLE"
    done
fi

echo ""
if [ ${#MISSING[@]} -eq 0 ] && [ ${#EMPTY[@]} -eq 0 ]; then
    echo "✓ All critical tables are present and populated!"
    echo "  Server should start successfully."
else
    echo "⚠️  Issues found. Server may have startup problems."
    echo "  Review missing/empty tables above."
fi

