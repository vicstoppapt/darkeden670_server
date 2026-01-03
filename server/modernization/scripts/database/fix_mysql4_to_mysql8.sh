#!/bin/bash

###############################################################################
# Fix MySQL 4 SQL Dump for MySQL 8 Compatibility
#
# This script fixes common MySQL 4 syntax issues for MySQL 8 compatibility:
# - TYPE=MyISAM → ENGINE=MyISAM
# - TYPE=InnoDB → ENGINE=InnoDB
# - Removes MYSQL40 sql_mode
# - Fixes other compatibility issues
#
###############################################################################

set -e

SQL_FILE="$1"

if [ -z "$SQL_FILE" ]; then
    echo "Usage: $0 <sql_file>"
    echo "Example: $0 database_backup/DARKEDEN.sql"
    exit 1
fi

if [ ! -f "$SQL_FILE" ]; then
    echo "Error: File not found: $SQL_FILE"
    exit 1
fi

echo "Fixing MySQL 4 → MySQL 8 compatibility issues in: $SQL_FILE"
echo ""

# Create backup
cp "$SQL_FILE" "${SQL_FILE}.backup"
echo "✓ Backup created: ${SQL_FILE}.backup"

# Fix TYPE= to ENGINE=
echo "Fixing TYPE=MyISAM → ENGINE=MyISAM..."
sed -i 's/TYPE=MyISAM/ENGINE=MyISAM/g' "$SQL_FILE"
sed -i 's/TYPE=InnoDB/ENGINE=InnoDB/g' "$SQL_FILE"
sed -i 's/TYPE=HEAP/ENGINE=MEMORY/g' "$SQL_FILE"
echo "✓ Fixed table engine syntax"

# Remove MYSQL40 compatibility mode
echo "Removing MYSQL40 compatibility mode..."
sed -i 's/MYSQL40//g' "$SQL_FILE"
sed -i "s/SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO,'/SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO'/g" "$SQL_FILE"
sed -i "s/,MYSQL40//g" "$SQL_FILE"
echo "✓ Removed MYSQL40 references"

# Fix zero dates and NOT NULL DEFAULT NULL conflicts
echo "Fixing zero dates and date defaults..."
# Replace zero dates
sed -i 's/0000-00-00/NULL/g' "$SQL_FILE"
# Fix NOT NULL DEFAULT NULL conflicts (remove NOT NULL if DEFAULT is NULL)
sed -i 's/date NOT NULL DEFAULT NULL/date DEFAULT NULL/g' "$SQL_FILE"
sed -i 's/datetime NOT NULL DEFAULT NULL/datetime DEFAULT NULL/g' "$SQL_FILE"
sed -i 's/timestamp NOT NULL DEFAULT NULL/timestamp DEFAULT NULL/g' "$SQL_FILE"
# Or set a valid default date instead
sed -i "s/date NOT NULL DEFAULT NULL/date NOT NULL DEFAULT '1970-01-01'/g" "$SQL_FILE"
sed -i "s/datetime NOT NULL DEFAULT NULL/datetime NOT NULL DEFAULT '1970-01-01 00:00:00'/g" "$SQL_FILE"
echo "✓ Fixed zero dates and date defaults"

# Fix old MySQL syntax
echo "Fixing other compatibility issues..."
sed -i 's/UNSIGNED INT/INT UNSIGNED/g' "$SQL_FILE"
sed -i 's/INTEGER/INT/g' "$SQL_FILE"
echo "✓ Fixed data type syntax"

echo ""
echo "=========================================="
echo "✓ SQL file fixed for MySQL 8 compatibility!"
echo "=========================================="
echo ""
echo "Original file backed up to: ${SQL_FILE}.backup"
echo "Fixed file: $SQL_FILE"
echo ""
echo "You can now import with:"
echo "  mysql -u elcastle -p DARKEDEN < $SQL_FILE"
echo ""

