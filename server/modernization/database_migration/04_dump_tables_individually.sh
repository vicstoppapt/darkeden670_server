#!/bin/bash
# Script to dump each table individually from VMware
# Run this on the VMware machine
# This allows for better control and verification

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS="123qwe"
OUTPUT_DIR="table_dumps"
LOG_FILE="dump_log_$(date +%Y%m%d_%H%M%S).txt"

echo "Dumping tables individually..."
echo "=========================================="

mkdir -p $OUTPUT_DIR

# Get list of all tables
echo "Getting table list..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT TABLE_NAME 
FROM information_schema.TABLES 
WHERE TABLE_SCHEMA = '$DB_NAME' 
ORDER BY TABLE_NAME;
" -N > table_list.txt

TOTAL_TABLES=$(wc -l < table_list.txt)
CURRENT=0

echo "Found $TOTAL_TABLES tables"
echo "Starting dump process..."
echo ""

while IFS= read -r TABLE_NAME; do
    CURRENT=$((CURRENT + 1))
    DUMP_FILE="$OUTPUT_DIR/${TABLE_NAME}.sql"
    
    echo "[$CURRENT/$TOTAL_TABLES] Dumping $TABLE_NAME..."
    
    # Get row count
    ROW_COUNT=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
        SELECT COUNT(*) FROM $TABLE_NAME;
    " -N 2>/dev/null || echo "0")
    
    # Dump table structure and data
    mysqldump -u $MYSQL_USER -p$MYSQL_PASS \
        --single-transaction \
        --no-create-info \
        --add-drop-table \
        $DB_NAME $TABLE_NAME > $DUMP_FILE 2>>$LOG_FILE
    
    if [ $? -eq 0 ]; then
        FILE_SIZE=$(stat -f%z "$DUMP_FILE" 2>/dev/null || stat -c%s "$DUMP_FILE" 2>/dev/null)
        echo "  ✓ $TABLE_NAME: $ROW_COUNT rows, $(numfmt --to=iec-i --suffix=B $FILE_SIZE 2>/dev/null || echo "${FILE_SIZE} bytes")"
    else
        echo "  ✗ $TABLE_NAME: FAILED (check $LOG_FILE)"
    fi
    
done < table_list.txt

echo ""
echo "=========================================="
echo "Dump completed!"
echo "  Tables dumped: $CURRENT/$TOTAL_TABLES"
echo "  Output directory: $OUTPUT_DIR/"
echo "  Log file: $LOG_FILE"
echo ""
echo "Next steps:"
echo "  1. Transfer $OUTPUT_DIR/ to WSL machine"
echo "  2. Run 07_import_tables.sh on WSL"

