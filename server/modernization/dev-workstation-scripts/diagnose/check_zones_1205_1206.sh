#!/bin/bash
# Comprehensive check for zones 1205 and 1206 loading issue

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
CONF_FILE="/mnt/c/games/DarkEdenv670/server/dev-workstation/conf/gameserver.conf"

echo "=========================================="
echo "Comprehensive Zone 1205/1206 Diagnostic"
echo "=========================================="
echo ""

# 1. Check database entries
echo "1. Database Check:"
echo "-------------------"
ZONE_INFO=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT ZoneID, ZoneGroupID, SmpFileName, SSIFilename FROM ZoneInfo WHERE ZoneID IN (1205, 1206);" -N 2>/dev/null | grep -v Warning)
if [ -z "$ZONE_INFO" ]; then
    echo "✗ Zones 1205/1206 NOT FOUND in ZoneInfo table!"
    exit 1
else
    echo "✓ Zones found in database:"
    echo "$ZONE_INFO"
fi

ZONE_GROUP_ID=$(echo "$ZONE_INFO" | head -1 | awk '{print $2}')
echo ""
echo "ZoneGroupID: $ZONE_GROUP_ID"
echo ""

ZONEGROUP_INFO=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT ZoneGroupID, ServerID, WorldID FROM ZoneGroupInfo WHERE ZoneGroupID = $ZONE_GROUP_ID;" -N 2>/dev/null | grep -v Warning)
echo "ZoneGroupInfo for ZoneGroupID $ZONE_GROUP_ID:"
echo "$ZONEGROUP_INFO"
echo ""

# 2. Check config
echo "2. Configuration Check:"
echo "----------------------"
SERVER_ID_CONF=$(grep -E "^ServerID\s*:" "$CONF_FILE" | awk '{print $3}')
WORLD_ID_CONF=$(grep -E "^WorldID\s*:" "$CONF_FILE" | awk '{print $3}')
echo "gameserver.conf ServerID: $SERVER_ID_CONF"
echo "gameserver.conf WorldID: $WORLD_ID_CONF"
echo ""

DB_SERVER_ID=$(echo "$ZONEGROUP_INFO" | awk '{print $2}')
DB_WORLD_ID=$(echo "$ZONEGROUP_INFO" | awk '{print $3}')

if [ "$DB_SERVER_ID" != "$SERVER_ID_CONF" ]; then
    echo "✗ MISMATCH: ZoneGroupInfo.ServerID ($DB_SERVER_ID) != gameserver.conf ServerID ($SERVER_ID_CONF)"
    echo "  This could prevent zones from loading!"
elif [ "$DB_WORLD_ID" != "$WORLD_ID_CONF" ]; then
    echo "⚠️  MISMATCH: ZoneGroupInfo.WorldID ($DB_WORLD_ID) != gameserver.conf WorldID ($WORLD_ID_CONF)"
else
    echo "✓ ServerID and WorldID match"
fi
echo ""

# 3. Check files
echo "3. File Check:"
echo "-------------"
HOME_PATH=$(grep -E "^HomePath\s*:" "$CONF_FILE" | awk '{print $3}')
echo "$ZONE_INFO" | while read -r ZoneID ZoneGroupID SmpFileName SSIFilename; do
    LOWER_SMP=$(echo "$SmpFileName" | tr '[:upper:]' '[:lower:]')
    LOWER_SSI=$(echo "$SSIFilename" | tr '[:upper:]' '[:lower:]')
    SMP_PATH="$HOME_PATH/data/$LOWER_SMP"
    SSI_PATH="$HOME_PATH/data/$LOWER_SSI"
    
    if [ -f "$SMP_PATH" ] && [ -f "$SSI_PATH" ]; then
        echo "✓ Zone $ZoneID: Both files exist"
    else
        echo "✗ Zone $ZoneID: Files missing or incorrect paths"
        echo "  SMP: $SMP_PATH ($([ -f "$SMP_PATH" ] && echo 'exists' || echo 'MISSING'))"
        echo "  SSI: $SSI_PATH ($([ -f "$SSI_PATH" ] && echo 'exists' || echo 'MISSING'))"
    fi
done
echo ""

# 4. Check if zones are being queried
echo "4. Zone Loading Logic Check:"
echo "----------------------------"
echo "Checking ZoneGroupManager query logic..."
echo "The server queries: SELECT * FROM ZoneInfo WHERE ZoneGroupID = X"
echo "Then checks if ZoneGroupInfo.ServerID matches gameserver.conf ServerID"
echo ""
echo "If ServerID doesn't match, zones might be filtered out during load."
echo ""

# 5. Generate fix script
echo "5. Recommended Fix:"
echo "------------------"
if [ "$DB_SERVER_ID" != "$SERVER_ID_CONF" ]; then
    echo "Updating ZoneGroupInfo.ServerID to match gameserver.conf..."
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "UPDATE ZoneGroupInfo SET ServerID = $SERVER_ID_CONF WHERE ZoneGroupID = $ZONE_GROUP_ID;" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "✓ Updated ZoneGroupInfo.ServerID to $SERVER_ID_CONF"
    else
        echo "✗ Failed to update ServerID"
    fi
fi
echo ""

echo "=========================================="
echo "Diagnostic Complete!"
echo "=========================================="

