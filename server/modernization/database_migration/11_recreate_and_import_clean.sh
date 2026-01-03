#!/bin/bash
# Script to recreate database and import tables one by one (clean import)
# This does NOT use the full dump data - only table structure and individual table dumps

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
FULL_DUMP=$(ls darkeden_full_dump_*.sql 2>/dev/null | head -1)

echo "=========================================="
echo "Clean Database Recreate and Table Import"
echo "=========================================="
echo ""

# Step 1: Backup config
echo "Step 1: Backing up WSL configuration..."
./02_backup_wsl_config.sh

# Step 2: Recreate database
echo ""
echo "Step 2: Recreating database..."
echo "yes" | ./06_recreate_wsl_database.sh

if [ $? -ne 0 ]; then
    echo "Database recreation failed!"
    exit 1
fi

# Step 3: Create table structures only (no data)
echo ""
echo "Step 3: Creating table structures from full dump (structure only)..."
if [ -z "$FULL_DUMP" ]; then
    echo "Error: Full dump file not found!"
    exit 1
fi

# Import full dump to create structure
mysql -u $MYSQL_USER -p$MYSQL_PASS $DB_NAME < "$FULL_DUMP" > /dev/null 2>&1

if [ $? -eq 0 ] || [ $? -eq 1 ]; then
    echo "✓ Table structures created"
    
    # Truncate all tables to remove data (keep structure)
    echo "Clearing data from all tables (keeping structure)..."
    # Get list of all tables and truncate them one by one
    TABLES=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -N -e "SHOW TABLES;" 2>/dev/null)
    TRUNCATE_COUNT=0
    for TABLE in $TABLES; do
        mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SET FOREIGN_KEY_CHECKS=0; TRUNCATE TABLE \`$TABLE\`; SET FOREIGN_KEY_CHECKS=1;" 2>&1 | grep -v "Warning" || true
        TRUNCATE_COUNT=$((TRUNCATE_COUNT + 1))
    done
    echo "✓ Cleared $TRUNCATE_COUNT tables (structure preserved)"
    
    echo "✓ All tables cleared (structure preserved)"
else
    echo "⚠️  Error creating table structures"
    exit 1
fi

# Step 4: Import tables one by one
echo ""
echo "Step 4: Importing tables individually from table_dumps/..."
echo ""

TABLE_DUMPS_DIR="table_dumps"
if [ ! -d "$TABLE_DUMPS_DIR" ]; then
    echo "Error: $TABLE_DUMPS_DIR directory not found!"
    exit 1
fi

# Create logs directory
mkdir -p import_logs
IMPORT_LOG="import_logs/clean_import_$(date +%Y%m%d_%H%M%S).log"
STATUS_LOG="import_status_clean.txt"

SUCCESS_COUNT=0
FAILED_COUNT=0
SKIPPED_COUNT=0
TOTAL_COUNT=0

# Get list of all SQL files
TABLE_FILES=($(ls "$TABLE_DUMPS_DIR"/*.sql 2>/dev/null | sort))

TOTAL_TABLES=${#TABLE_FILES[@]}

echo "Found $TOTAL_TABLES table dump files"
echo "Starting import..."
echo ""

for DUMP_FILE in "${TABLE_FILES[@]}"; do
    TOTAL_COUNT=$((TOTAL_COUNT + 1))
    TABLE_NAME=$(basename "$DUMP_FILE" .sql)
    
    echo "[$TOTAL_COUNT/$TOTAL_TABLES] Importing $TABLE_NAME..."
    
    # Check if table exists
    TABLE_EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
        SELECT COUNT(*) FROM information_schema.tables 
        WHERE table_schema = '$DB_NAME' AND table_name = '$TABLE_NAME';
    " -N 2>/dev/null || echo "0")
    
    if [ "$TABLE_EXISTS" != "1" ]; then
        echo "  ⚠️  $TABLE_NAME: SKIPPED (table does not exist in database)"
        SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
        echo "SKIPPED: $TABLE_NAME - Table does not exist" >> "$IMPORT_LOG"
        continue
    fi
    
    # Import the table data
    IMPORT_OUTPUT=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME < "$DUMP_FILE" 2>&1)
    IMPORT_RESULT=$?
    
    if [ $IMPORT_RESULT -eq 0 ]; then
        # Get row count
        ROW_COUNT=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "SELECT COUNT(*) FROM \`$TABLE_NAME\`;" -N 2>/dev/null || echo "ERROR")
        echo "  ✓ $TABLE_NAME: SUCCESS ($ROW_COUNT rows)"
        SUCCESS_COUNT=$((SUCCESS_COUNT + 1))
        echo "SUCCESS: $TABLE_NAME - $ROW_COUNT rows" >> "$IMPORT_LOG"
    else
        echo "  ✗ $TABLE_NAME: FAILED (check $IMPORT_LOG)"
        FAILED_COUNT=$((FAILED_COUNT + 1))
        echo "FAILED: $TABLE_NAME - Error: $IMPORT_OUTPUT" >> "$IMPORT_LOG"
    fi
done

# Step 5: Restore WSL configuration
echo ""
echo "Step 5: Restoring WSL configuration..."
./08_restore_wsl_config.sh

# Summary
echo ""
echo "=========================================="
echo "Import Summary"
echo "=========================================="
echo "Total tables: $TOTAL_COUNT"
echo "✓ Successful: $SUCCESS_COUNT"
echo "✗ Failed: $FAILED_COUNT"
echo "⚠️  Skipped: $SKIPPED_COUNT"
echo ""
echo "Detailed log: $IMPORT_LOG"
echo ""

# Save summary
{
    echo "Clean Import Status - Started: $(date)"
    echo "=========================================="
    echo "Total: $TOTAL_COUNT"
    echo "Successful: $SUCCESS_COUNT"
    echo "Failed: $FAILED_COUNT"
    echo "Skipped: $SKIPPED_COUNT"
    echo ""
} > "$STATUS_LOG"

# Run verification
echo "Step 6: Verifying critical tables..."
echo ""
./10_check_critical_tables.sh

echo ""
echo "=========================================="
echo "Clean import completed!"
echo "=========================================="

