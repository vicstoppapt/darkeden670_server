#!/bin/bash
# Script to import tables one by one with verification
# Run this on WSL

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
DUMP_DIR="table_dumps"
LOG_DIR="import_logs"
STATUS_FILE="import_status.txt"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

echo "Importing tables with verification..."
echo "=========================================="

mkdir -p $LOG_DIR

# Check if dump directory exists
if [ ! -d "$DUMP_DIR" ]; then
    echo "Error: Directory $DUMP_DIR not found!"
    echo "Please copy table dumps to $DUMP_DIR/"
    exit 1
fi

# Initialize status file
echo "Import Status - Started: $(date)" > $STATUS_FILE
echo "==========================================" >> $STATUS_FILE

# Count SQL files
TOTAL_FILES=$(find $DUMP_DIR -maxdepth 1 -name "*.sql" -type f | wc -l)
CURRENT=0
SUCCESS=0
FAILED=0
SKIPPED=0

# Check database connection
echo "Checking database connection..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT 1;" > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "Error: Cannot connect to database $DB_NAME!"
    echo "Check MySQL credentials and that database exists."
    exit 1
fi
echo "✓ Database connection OK"
echo ""

if [ $TOTAL_FILES -eq 0 ]; then
    echo "Error: No .sql files found in $DUMP_DIR/"
    exit 1
fi

echo "Found $TOTAL_FILES table dump files"
echo "Starting import..."
echo "NOTE: These are data-only dumps. Tables must exist before importing."
echo ""

for DUMP_FILE in $DUMP_DIR/*.sql; do
    if [ ! -f "$DUMP_FILE" ]; then
        continue
    fi
    
    CURRENT=$((CURRENT + 1))
    TABLE_NAME=$(basename "$DUMP_FILE" .sql)
    LOG_FILE="$LOG_DIR/${TABLE_NAME}_${TIMESTAMP}.log"
    
    echo "[$CURRENT/$TOTAL_FILES] Importing $TABLE_NAME..."
    
    # Check if table exists (dumps are data-only, tables must be created first)
    TABLE_EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
        SELECT COUNT(*) FROM information_schema.TABLES 
        WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE_NAME';
    " -N 2>/dev/null || echo "0")
    
    if [ "$TABLE_EXISTS" != "1" ]; then
        SKIPPED=$((SKIPPED + 1))
        echo "  ⚠️  $TABLE_NAME: Table does not exist (skip or create table first)"
        echo "SKIPPED: $TABLE_NAME - Table does not exist" >> $STATUS_FILE
        continue
    fi
    
    # Import table
    mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME < "$DUMP_FILE" > "$LOG_FILE" 2>&1
    
    if [ $? -eq 0 ]; then
        # Verify import - get row count
        ROW_COUNT=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
            SELECT COUNT(*) FROM $TABLE_NAME;
        " -N 2>/dev/null || echo "0")
        
        SUCCESS=$((SUCCESS + 1))
        echo "  ✓ $TABLE_NAME: $ROW_COUNT rows"
        echo "SUCCESS: $TABLE_NAME - $ROW_COUNT rows" >> $STATUS_FILE
    else
        FAILED=$((FAILED + 1))
        echo "  ✗ $TABLE_NAME: FAILED (check $LOG_FILE)"
        echo "FAILED: $TABLE_NAME - See $LOG_FILE" >> $STATUS_FILE
        
        # Show error details
        if [ -f "$LOG_FILE" ]; then
            # Get last few lines of error
            ERROR_LINES=$(tail -5 "$LOG_FILE" | grep -i "error\|warning\|failed" || tail -3 "$LOG_FILE")
            echo "    Error details:"
            echo "$ERROR_LINES" | sed 's/^/      /'
        fi
    fi
done

echo ""
echo "=========================================="
echo "Import completed!"
echo "  Total files: $TOTAL_FILES"
echo "  Success: $SUCCESS"
echo "  Failed: $FAILED"
echo "  Skipped: $SKIPPED"
echo ""
echo "Status file: $STATUS_FILE"
echo "Logs directory: $LOG_DIR/"
echo ""

if [ $SKIPPED -gt 0 ]; then
    echo "⚠️  Some tables were skipped (table does not exist):"
    grep "^SKIPPED:" $STATUS_FILE | cut -d' ' -f2 | head -10
    if [ $(grep "^SKIPPED:" $STATUS_FILE | wc -l) -gt 10 ]; then
        echo "  ... and $(($(grep "^SKIPPED:" $STATUS_FILE | wc -l) - 10)) more"
    fi
    echo ""
    echo "  You may need to create these tables first using the schema dump."
    echo ""
fi

if [ $FAILED -gt 0 ]; then
    echo "⚠️  Some tables failed to import!"
    echo "   Check $STATUS_FILE and $LOG_DIR/ for details"
    echo ""
    echo "Failed tables:"
    grep "^FAILED:" $STATUS_FILE | cut -d' ' -f2 | head -10
    if [ $(grep "^FAILED:" $STATUS_FILE | wc -l) -gt 10 ]; then
        echo "  ... and $(($(grep "^FAILED:" $STATUS_FILE | wc -l) - 10)) more"
    fi
fi

if [ $FAILED -eq 0 ] && [ $SKIPPED -eq 0 ]; then
    echo "✓ All tables imported successfully!"
fi

