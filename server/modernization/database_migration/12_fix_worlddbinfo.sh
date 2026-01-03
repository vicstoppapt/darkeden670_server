#!/bin/bash
# Script to fix WorldDBInfo and ServerInfo tables with correct WSL connection details

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "=========================================="
echo "Fixing WorldDBInfo Configuration"
echo "=========================================="
echo ""

# Check current WorldDBInfo
echo "Current WorldDBInfo:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT * FROM WorldDBInfo;" 2>&1 | grep -v "Warning"
echo ""

# Fix WorldDBInfo with correct WSL connection details
echo "Updating WorldDBInfo with WSL connection details..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME << 'SQL'
-- Delete existing entries
DELETE FROM WorldDBInfo WHERE 1=1;

-- Insert correct WSL connection information for all worlds
-- Based on gameserver.conf: Host=127.0.0.1, DB=DARKEDEN, User=elcastle, Password=elca005, Port=3306
INSERT INTO WorldDBInfo (WorldID, Host, DB, User, Password, Port) VALUES
(0, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306),
(1, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306),
(2, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306),
(3, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306);
SQL

if [ $? -eq 0 ]; then
    echo "✓ WorldDBInfo updated successfully!"
else
    echo "✗ Failed to update WorldDBInfo"
    exit 1
fi

echo ""
echo "Updated WorldDBInfo:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT * FROM WorldDBInfo ORDER BY WorldID;" 2>&1 | grep -v "Warning"
echo ""

# Check if ServerInfo table exists and needs fixing
echo "Checking ServerInfo table..."
SERVER_INFO_EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -N -e "
    SELECT COUNT(*) FROM information_schema.tables 
    WHERE table_schema = '$DB_NAME' AND table_name = 'ServerInfo';
" 2>/dev/null || echo "0")

if [ "$SERVER_INFO_EXISTS" = "1" ]; then
    echo "ServerInfo table exists. Current contents:"
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT * FROM ServerInfo LIMIT 5;" 2>&1 | grep -v "Warning"
    echo ""
    echo "✓ ServerInfo table found (no changes needed)"
else
    echo "⚠️  ServerInfo table not found (this is OK if not used)"
fi

echo ""
echo "=========================================="
echo "Configuration Fix Complete!"
echo "=========================================="
echo ""
echo "WorldDBInfo now configured for:"
echo "  Host: 127.0.0.1"
echo "  Database: DARKEDEN"
echo "  User: elcastle"
echo "  Password: elca005"
echo "  Port: 3306"
echo ""
echo "All WorldIDs (0, 1, 2, 3) are configured."
echo ""
echo "Make sure the MySQL user 'elcastle' exists with password 'elca005':"
echo "  mysql -u root -p -e \"CREATE USER IF NOT EXISTS 'elcastle'@'localhost' IDENTIFIED BY 'elca005';\""
echo "  mysql -u root -p -e \"GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';\""
echo "  mysql -u root -p -e \"FLUSH PRIVILEGES;\""

