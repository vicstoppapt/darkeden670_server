#!/bin/bash
# Script to delete and recreate the WSL database
# ⚠️ WARNING: This will DELETE the current database!
# Run this on WSL

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "=========================================="
echo "WARNING: This will DELETE the database!"
echo "Database: $DB_NAME"
echo "=========================================="
read -p "Are you sure you want to continue? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo "Cancelled."
    exit 0
fi

echo ""
echo "Recreating database: $DB_NAME"
echo "=========================================="

# Drop database
echo "1. Dropping existing database..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -e "DROP DATABASE IF EXISTS $DB_NAME;" || {
    echo "Failed to drop database!"
    exit 1
}

# Create database
echo "2. Creating new database..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -e "CREATE DATABASE $DB_NAME CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" || {
    echo "Failed to create database!"
    exit 1
}

# Verify
echo "3. Verifying database creation..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -e "USE $DB_NAME; SHOW TABLES;" > /dev/null 2>&1 || {
    echo "Failed to verify database!"
    exit 1
}

echo ""
echo "✓ Database recreated successfully!"
echo "  Database: $DB_NAME"
echo "  Character Set: utf8mb4"
echo "  Collation: utf8mb4_unicode_ci"
echo ""
echo "Next steps:"
echo "  1. Import tables using 07_import_tables.sh"
echo "  2. Or import full dump using: mysql -u root -p $DB_NAME < dump_file.sql"

