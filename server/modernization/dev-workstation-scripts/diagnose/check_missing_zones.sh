#!/bin/bash
# Check if zones 1205 and 1206 exist in database and why they might not be loading

MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
DB_NAME="DARKEDEN"

echo "=========================================="
echo "Checking Zones 1205 and 1206"
echo "=========================================="
echo ""

# Check if zones exist in ZoneInfo table
echo "1. Checking ZoneInfo table:"
mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" "$DB_NAME" -e "
SELECT 
    ZoneID, 
    ZoneGroupID, 
    FullName, 
    ShortName, 
    SmpFileName, 
    SSIFilename 
FROM ZoneInfo 
WHERE ZoneID IN (1205, 1206);
" 2>/dev/null

echo ""
echo "2. Checking if their ZoneGroup exists:"
mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" "$DB_NAME" -e "
SELECT DISTINCT
    zi.ZoneGroupID,
    COUNT(*) as ZoneCount
FROM ZoneInfo zi
WHERE zi.ZoneID IN (1205, 1206)
GROUP BY zi.ZoneGroupID;
" 2>/dev/null

echo ""
echo "3. Checking if zone files exist:"
if [ -f "data/castle_hexserius.smp" ]; then
    echo "  ✓ data/castle_hexserius.smp exists"
else
    echo "  ✗ data/castle_hexserius.smp NOT FOUND"
fi

if [ -f "data/castle_hexserius.ssi" ]; then
    echo "  ✓ data/castle_hexserius.ssi exists"
else
    echo "  ✗ data/castle_hexserius.ssi NOT FOUND"
fi

echo ""
echo "4. Checking HeroItemManager references:"
mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" "$DB_NAME" -e "
SELECT 'Zone 1205 references' as Info;
-- Add query for HeroItemManager zone references if table exists
" 2>/dev/null || echo "  (No HeroItemManager table to check)"

echo ""
echo "=========================================="

