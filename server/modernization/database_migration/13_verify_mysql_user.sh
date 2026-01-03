#!/bin/bash
# Script to verify and create MySQL user for DarkEden server

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
SERVER_USER="elcastle"
SERVER_PASS="elca005"

echo "=========================================="
echo "Verifying MySQL User for DarkEden Server"
echo "=========================================="
echo ""

# Check if user exists
echo "Checking if user '$SERVER_USER@localhost' exists..."
USER_EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -N -e "
    SELECT COUNT(*) FROM mysql.user WHERE User='$SERVER_USER' AND Host='localhost';
" 2>&1 | grep -v "Warning" | tail -1)

if [ "$USER_EXISTS" = "0" ] || [ "$USER_EXISTS" = "" ]; then
    echo "User does not exist. Creating..."
    mysql -u $MYSQL_USER -p$MYSQL_PASS <<SQL 2>&1 | grep -v "Warning"
CREATE USER '$SERVER_USER'@'localhost' IDENTIFIED BY '$SERVER_PASS';
GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$SERVER_USER'@'localhost';
FLUSH PRIVILEGES;
SQL
    echo "✓ User created successfully!"
else
    echo "✓ User already exists. Updating password..."
    mysql -u $MYSQL_USER -p$MYSQL_PASS <<SQL 2>&1 | grep -v "Warning"
ALTER USER '$SERVER_USER'@'localhost' IDENTIFIED BY '$SERVER_PASS';
GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$SERVER_USER'@'localhost';
FLUSH PRIVILEGES;
SQL
    echo "✓ Password updated and privileges granted!"
fi

# Verify connection
echo ""
echo "Testing connection with server user..."
mysql -u $SERVER_USER -p$SERVER_PASS -D $DB_NAME -e "SELECT 'Connection successful!' AS Status, DATABASE() AS CurrentDB;" 2>&1 | grep -v "Warning"

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✓ MySQL User Configuration Complete!"
    echo "=========================================="
    echo ""
    echo "Summary:"
    echo "  User: $SERVER_USER@localhost"
    echo "  Database: $DB_NAME"
    echo "  Connection: OK"
    echo ""
    echo "WorldDBInfo is configured with:"
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT WorldID, Host, DB, User, Port FROM WorldDBInfo ORDER BY WorldID;" 2>&1 | grep -v "Warning"
else
    echo ""
    echo "✗ Connection test failed! Check credentials."
    exit 1
fi

