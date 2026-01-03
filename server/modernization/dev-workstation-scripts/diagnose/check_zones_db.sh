#!/bin/bash
# Script to check if zones 1205 and 1206 exist in the database

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "=========================================="
echo "Checking Zones 1205 and 1206 in Database"
echo "=========================================="
echo ""

echo "1. Checking ZoneInfo table for zones 1205 and 1206:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT ZoneID, ZoneGroupID, FullName, ShortName, SmpFileName, SSIFilename 
FROM ZoneInfo 
WHERE ZoneID IN (1205, 1206);
" 2>&1 | grep -v Warning

echo ""
echo "2. Checking total number of zones in database:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT COUNT(*) as 'Total Zones' FROM ZoneInfo;
" 2>&1 | grep -v Warning

echo ""
echo "3. Checking ZoneGroupID 2 (zones 1205 and 1206 belong to this group):"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT ZoneGroupID, COUNT(*) as ZoneCount 
FROM ZoneInfo 
WHERE ZoneGroupID = 2 
GROUP BY ZoneGroupID;
" 2>&1 | grep -v Warning

echo ""
echo "4. Checking ZoneGroupInfo for ZoneGroupID 2:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT * FROM ZoneGroupInfo WHERE ZoneGroupID = 2;
" 2>&1 | grep -v Warning

echo ""
echo "5. Verifying file paths match database:"
echo "   Expected files (from database):"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT CONCAT('  data/', SmpFileName) as SMP_File, 
       CONCAT('  data/', SSIFilename) as SSI_File
FROM ZoneInfo 
WHERE ZoneID IN (1205, 1206);
" 2>&1 | grep -v Warning | grep -v SMP_File

echo ""
echo "6. Checking if files actually exist on disk:"
DATA_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data"
for file in castle_pentanus.smp castle_pentanus.ssi castle_hexserius.smp castle_hexserius.ssi; do
    if [ -f "$DATA_DIR/$file" ]; then
        echo "  ✓ $file exists ($(stat -c%s "$DATA_DIR/$file" 2>/dev/null || echo "unknown") bytes)"
    else
        echo "  ✗ $file MISSING"
    fi
done

echo ""
echo "=========================================="
echo "Diagnosis Complete!"
echo "=========================================="
echo ""
echo "NOTE: If zones 1205 and 1206 exist in the database and files are present,"
echo "      but the server still shows 'No Such ZoneInfo', the server needs"
echo "      to be RESTARTED to load these zones."
echo ""

