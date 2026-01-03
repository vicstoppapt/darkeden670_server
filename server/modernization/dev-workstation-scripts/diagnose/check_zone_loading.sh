#!/bin/bash
# Detailed zone loading diagnostic

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
PROJECT_ROOT="/mnt/c/games/DarkEdenv670/server/dev-workstation"

echo "=========================================="
echo "Zone Loading Diagnostic for 1205 and 1206"
echo "=========================================="
echo ""

echo "1. Checking if zones exist in database:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME <<SQL 2>&1 | grep -v Warning
SELECT ZoneID, ZoneGroupID, SmpFileName, SSIFilename 
FROM ZoneInfo 
WHERE ZoneID IN (1205, 1206);
SQL

echo ""
echo "2. Checking ZoneGroupID 2 exists in ZoneGroupInfo:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME <<SQL 2>&1 | grep -v Warning
SELECT * FROM ZoneGroupInfo WHERE ZoneGroupID = 2;
SQL

echo ""
echo "3. Checking file existence (exact paths):"
DATA_DIR="$PROJECT_ROOT/data"
echo "   HomePath from config: $PROJECT_ROOT"
echo "   Expected data directory: $DATA_DIR"
echo ""
for zone in 1205 1206; do
    if [ $zone -eq 1205 ]; then
        files="castle_pentanus.smp castle_pentanus.ssi"
    else
        files="castle_hexserius.smp castle_hexserius.ssi"
    fi
    echo "   Zone $zone:"
    for file in $files; do
        fullpath="$DATA_DIR/$file"
        if [ -f "$fullpath" ]; then
            size=$(stat -c%s "$fullpath" 2>/dev/null || echo "unknown")
            perms=$(stat -c%a "$fullpath" 2>/dev/null || echo "unknown")
            echo "     ✓ $file exists ($size bytes, $perms permissions)"
        else
            echo "     ✗ $file MISSING at $fullpath"
        fi
    done
done

echo ""
echo "4. Checking server logs for zone 1205/1206 initialization:"
if [ -f "$PROJECT_ROOT/log/gameserver.log" ]; then
    echo "   Searching for zone initialization messages..."
    INIT_COUNT=$(grep -c "1205.*ZONE INITIALIZATION" "$PROJECT_ROOT/log/gameserver.log" 2>/dev/null || echo "0")
    if [ "$INIT_COUNT" -gt 0 ]; then
        echo "   ✓ Found zone 1205 initialization attempts: $INIT_COUNT"
        grep "1205.*ZONE INITIALIZATION" "$PROJECT_ROOT/log/gameserver.log" | tail -3
    else
        echo "   ✗ No zone 1205 initialization found in logs"
    fi
    
    INIT_COUNT=$(grep -c "1206.*ZONE INITIALIZATION" "$PROJECT_ROOT/log/gameserver.log" 2>/dev/null || echo "0")
    if [ "$INIT_COUNT" -gt 0 ]; then
        echo "   ✓ Found zone 1206 initialization attempts: $INIT_COUNT"
        grep "1206.*ZONE INITIALIZATION" "$PROJECT_ROOT/log/gameserver.log" | tail -3
    else
        echo "   ✗ No zone 1206 initialization found in logs"
    fi
    
    echo ""
    echo "   Checking for zone loading errors:"
    grep -i "1205\|1206\|castle_pentanus\|castle_hexserius" "$PROJECT_ROOT/log/gameserver.log" | grep -i "error\|fail\|does not exist" | tail -10
else
    echo "   ✗ Log file not found: $PROJECT_ROOT/log/gameserver.log"
fi

echo ""
echo "5. Checking zone load order - are zones 1205/1206 queried correctly?"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME <<SQL 2>&1 | grep -v Warning
SELECT ZoneID, ZoneGroupID 
FROM ZoneInfo 
WHERE ZoneGroupID = 2 
ORDER BY ZoneID 
LIMIT 130;
SQL

echo ""
echo "6. Checking if ServerID matches (WorldID = 1, ServerID should be 0 or 1):"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME <<SQL 2>&1 | grep -v Warning
SELECT ZoneGroupID, ServerID FROM ZoneGroupInfo WHERE ZoneGroupID = 2;
SQL

echo ""
echo "=========================================="
echo "Diagnosis Complete!"
echo "=========================================="
echo ""
echo "If zones exist in DB and files exist, but no initialization found in logs,"
echo "the zones may not be loading because:"
echo "  1. ZoneGroupID 2 ServerID doesn't match WorldID/ServerID in config"
echo "  2. Zones failed silently during ZoneGroupManager::load()"
echo "  3. Server needs to be stopped and restarted cleanly"
echo ""

