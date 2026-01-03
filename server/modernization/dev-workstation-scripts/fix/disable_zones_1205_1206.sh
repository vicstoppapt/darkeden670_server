#!/bin/bash
# Temporarily disable zones 1205 and 1206 by marking them as unavailable
# This allows the server to start without trying to load these corrupted zones

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "=========================================="
echo "Temporarily Disabling Zones 1205 and 1206"
echo "=========================================="
echo ""

# Backup current state
echo "1. Backing up current ZoneInfo for 1205/1206..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
    SELECT * FROM ZoneInfo WHERE ZoneID IN (1205, 1206);
" > /tmp/zone_1205_1206_backup_$(date +%Y%m%d_%H%M%S).sql 2>/dev/null
echo "   ✓ Backup saved"
echo ""

# Option 1: Mark as unavailable (recommended - keeps data intact)
echo "2. Marking zones as unavailable (Available = 0)..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
    UPDATE ZoneInfo 
    SET Available = 0 
    WHERE ZoneID IN (1205, 1206);
" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "   ✓ Zones 1205 and 1206 marked as unavailable"
else
    echo "   ✗ Failed to update zones"
    exit 1
fi
echo ""

# Option 2: Rename them (alternative - makes them invisible to queries)
# Uncomment if you prefer this approach:
# echo "2. Renaming zones to disable them..."
# mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
#     UPDATE ZoneInfo 
#     SET ZoneID = ZoneID + 10000,
#         FullName = CONCAT('DISABLED_', FullName),
#         ShortName = CONCAT('DISABLED_', ShortName)
#     WHERE ZoneID IN (1205, 1206);
# " 2>/dev/null

# Verify
echo "3. Verifying changes..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
    SELECT ZoneID, FullName, ShortName, Available 
    FROM ZoneInfo 
    WHERE ZoneID IN (1205, 1206);
" 2>/dev/null | grep -v Warning
echo ""

echo "=========================================="
echo "Zones Disabled Successfully!"
echo "=========================================="
echo ""
echo "Zones 1205 and 1206 are now marked as unavailable."
echo "The server will skip loading them during startup."
echo ""
echo "To re-enable later, run:"
echo "  UPDATE ZoneInfo SET Available = 1 WHERE ZoneID IN (1205, 1206);"
echo ""
echo "Backup saved to: /tmp/zone_1205_1206_backup_*.sql"
echo ""