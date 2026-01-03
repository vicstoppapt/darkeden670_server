#!/bin/bash
# Script to dump the entire database from VMware
# Run this on the VMware machine

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS="123qwe"
DUMP_FILE="darkeden_full_dump_$(date +%Y%m%d_%H%M%S).sql"

echo "Dumping entire database: $DB_NAME"
echo "=========================================="
echo "This may take several minutes..."
echo ""

mysqldump -u $MYSQL_USER -p$MYSQL_PASS \
    --single-transaction \
    --routines \
    --triggers \
    --events \
    --add-drop-database \
    --databases $DB_NAME > $DUMP_FILE

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Database dump completed successfully!"
    echo "  File: $DUMP_FILE"
    echo "  Size: $(du -h $DUMP_FILE | cut -f1)"
    echo ""
    echo "Next steps:"
    echo "  1. Transfer this file to WSL machine"
    echo "  2. Run 06_recreate_wsl_database.sh on WSL"
    echo "  3. Import using: mysql -u root -p < $DUMP_FILE"
else
    echo ""
    echo "✗ Database dump failed!"
    echo "  Check MySQL credentials and permissions"
    exit 1
fi

