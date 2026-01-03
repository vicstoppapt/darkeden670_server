#!/bin/bash
# Fix ZoneGroupInfo ServerID mismatch
# The gameserver.conf has ServerID=0, but ZoneGroupID 2 has ServerID=1
# This might prevent zones from loading

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "=========================================="
echo "Checking and Fixing ZoneGroupInfo ServerID"
echo "=========================================="
echo ""

echo "1. Current ZoneGroupInfo ServerID values:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT ZoneGroupID, ServerID 
FROM ZoneGroupInfo 
ORDER BY ZoneGroupID;
" 2>&1 | grep -v Warning

echo ""
echo "2. Checking gameserver.conf ServerID (should be 0):"
grep "ServerID" /mnt/c/games/DarkEdenv670/server/dev-workstation/conf/gameserver.conf

echo ""
echo "3. The issue: ZoneGroupID 2 has ServerID=1, but gameserver.conf has ServerID=0"
echo ""
read -p "Update ZoneGroupID 2 to ServerID=0? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Updating ZoneGroupID 2 ServerID to 0..."
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
    UPDATE ZoneGroupInfo SET ServerID = 0 WHERE ZoneGroupID = 2;
    " 2>&1 | grep -v Warning
    
    echo ""
    echo "✓ Updated! New values:"
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
    SELECT ZoneGroupID, ServerID 
    FROM ZoneGroupInfo 
    WHERE ZoneGroupID = 2;
    " 2>&1 | grep -v Warning
    
    echo ""
    echo "Now restart the gameserver for changes to take effect."
else
    echo "Skipped."
fi

echo ""
echo "=========================================="

