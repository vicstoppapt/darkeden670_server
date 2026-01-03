#!/bin/bash
# Script to restore WSL-specific configuration after migration
# Run this on WSL after importing tables

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
CONFIG_DIR="wsl_config_backup"

echo "Restoring WSL configuration..."
echo "=========================================="

# Check if config backup exists
if [ ! -d "$CONFIG_DIR" ]; then
    echo "Warning: Configuration backup directory not found!"
    echo "Creating default WSL configuration..."
    
    # Create default WorldDBInfo for WSL
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME << 'SQL'
-- Default WSL WorldDBInfo configuration
-- Update with your actual WSL MySQL connection details

DELETE FROM WorldDBInfo WHERE 1=1;

INSERT INTO WorldDBInfo (WorldID, Host, Port, Database, User, Password, Description) VALUES
(1, 'localhost', 3306, 'DARKEDEN', 'root', 'Root@123', 'WSL Development Database');

SELECT * FROM WorldDBInfo;
SQL
    
    echo "✓ Default configuration created"
    exit 0
fi

# List available backups
echo "Available configuration backups:"
ls -1 $CONFIG_DIR/WorldDBInfo_*.sql 2>/dev/null | sed 's/.*WorldDBInfo_//' | sed 's/.sql//' | nl

if [ $? -ne 0 ]; then
    echo "No backups found. Creating default configuration..."
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME << 'SQL'
DELETE FROM WorldDBInfo WHERE 1=1;
INSERT INTO WorldDBInfo (WorldID, Host, Port, Database, User, Password, Description) VALUES
(1, 'localhost', 3306, 'DARKEDEN', 'root', 'Root@123', 'WSL Development Database');
SQL
    exit 0
fi

read -p "Enter timestamp to restore (or 'latest' for most recent): " TIMESTAMP

if [ "$TIMESTAMP" = "latest" ]; then
    BACKUP_FILE=$(ls -t $CONFIG_DIR/WorldDBInfo_*.sql | head -1)
    TIMESTAMP=$(basename "$BACKUP_FILE" .sql | sed 's/WorldDBInfo_//')
else
    BACKUP_FILE="$CONFIG_DIR/WorldDBInfo_${TIMESTAMP}.sql"
fi

if [ ! -f "$BACKUP_FILE" ]; then
    echo "Error: Backup file not found: $BACKUP_FILE"
    exit 1
fi

echo ""
echo "Restoring from: $BACKUP_FILE"

# Restore WorldDBInfo
echo "1. Restoring WorldDBInfo..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME < "$BACKUP_FILE" || {
    echo "Failed to restore WorldDBInfo!"
    exit 1
}

# Update with WSL-specific settings if needed
echo "2. Updating WSL connection details..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME << 'SQL'
-- Update localhost connections to use WSL MySQL
UPDATE WorldDBInfo 
SET Host = 'localhost', 
    Port = 3306, 
    Database = 'DARKEDEN',
    User = 'root'
WHERE Host != 'localhost' OR Port != 3306;
SQL

# Restore ServerInfo if exists
if [ -f "$CONFIG_DIR/ServerInfo_${TIMESTAMP}.sql" ]; then
    echo "3. Restoring ServerInfo..."
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME < "$CONFIG_DIR/ServerInfo_${TIMESTAMP}.sql" || {
        echo "Warning: Failed to restore ServerInfo (may not exist)"
    }
fi

# Verify
echo ""
echo "Verifying configuration..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT * FROM WorldDBInfo;
"

echo ""
echo "✓ Configuration restored successfully!"

