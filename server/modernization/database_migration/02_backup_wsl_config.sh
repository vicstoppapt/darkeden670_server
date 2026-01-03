#!/bin/bash
# Script to backup WSL-specific configuration before migration
# Run this on WSL BEFORE deleting/recreating the database

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
BACKUP_DIR="wsl_config_backup"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

echo "Backing up WSL configuration..."
echo "=========================================="

mkdir -p $BACKUP_DIR

# Backup WorldDBInfo (database connection info)
echo "Backing up WorldDBInfo..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT * FROM WorldDBInfo;
" > $BACKUP_DIR/WorldDBInfo_${TIMESTAMP}.sql

# Backup ServerInfo if exists
echo "Checking for ServerInfo table..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT * FROM ServerInfo;
" > $BACKUP_DIR/ServerInfo_${TIMESTAMP}.sql 2>/dev/null || echo "ServerInfo table not found (OK)"

# Create restore script
cat > $BACKUP_DIR/restore_config.sh << 'EOF'
#!/bin/bash
# Script to restore WSL configuration after migration
# Usage: ./restore_config.sh <timestamp>

TIMESTAMP=$1
if [ -z "$TIMESTAMP" ]; then
    echo "Usage: $0 <timestamp>"
    echo "Available backups:"
    ls -1 WorldDBInfo_*.sql | sed 's/WorldDBInfo_//' | sed 's/.sql//'
    exit 1
fi

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "Restoring WSL configuration from backup $TIMESTAMP..."

# Restore WorldDBInfo
if [ -f "WorldDBInfo_${TIMESTAMP}.sql" ]; then
    echo "Restoring WorldDBInfo..."
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME < "WorldDBInfo_${TIMESTAMP}.sql"
fi

# Restore ServerInfo if exists
if [ -f "ServerInfo_${TIMESTAMP}.sql" ]; then
    echo "Restoring ServerInfo..."
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME < "ServerInfo_${TIMESTAMP}.sql"
fi

echo "Configuration restored!"
EOF

chmod +x $BACKUP_DIR/restore_config.sh

echo ""
echo "Configuration backed up to: $BACKUP_DIR/"
echo "To restore: cd $BACKUP_DIR && ./restore_config.sh $TIMESTAMP"

