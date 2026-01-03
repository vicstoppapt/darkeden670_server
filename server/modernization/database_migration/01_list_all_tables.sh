#!/bin/bash
# Script to list all tables in the old VMware database
# Run this on the VMware machine

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS="123qwe"
OUTPUT_FILE="vmware_table_list.txt"

echo "Listing all tables in database: $DB_NAME"
echo "=========================================="

mysql -u $MYSQL_USER -p$MYSQL_PASS -e "
USE $DB_NAME;
SELECT TABLE_NAME 
FROM information_schema.TABLES 
WHERE TABLE_SCHEMA = '$DB_NAME' 
ORDER BY TABLE_NAME;
" > $OUTPUT_FILE

echo ""
echo "Table count:"
mysql -u $MYSQL_USER -p$MYSQL_PASS -e "
SELECT COUNT(*) as 'Table Count'
FROM information_schema.TABLES 
WHERE TABLE_SCHEMA = '$DB_NAME';
"

echo ""
echo "Tables listed in: $OUTPUT_FILE"
echo ""
echo "Getting row counts for each table..."
echo "=========================================="

# Create detailed table info file
DETAILED_FILE="vmware_table_details.txt"
echo "Table Name | Row Count | Table Size" > $DETAILED_FILE
echo "-----------------------------------" >> $DETAILED_FILE

mysql -u $MYSQL_USER -p$MYSQL_PASS -e "
USE $DB_NAME;
SELECT 
    t.TABLE_NAME,
    COALESCE(t.TABLE_ROWS, 0) as 'Rows',
    ROUND(((t.DATA_LENGTH + t.INDEX_LENGTH) / 1024 / 1024), 2) as 'Size (MB)'
FROM information_schema.TABLES t
WHERE t.TABLE_SCHEMA = '$DB_NAME'
ORDER BY t.TABLE_NAME;
" >> $DETAILED_FILE

echo "Detailed table information saved to: $DETAILED_FILE"

