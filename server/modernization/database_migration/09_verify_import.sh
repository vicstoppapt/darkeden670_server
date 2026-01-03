#!/bin/bash
# Script to verify table import was successful
# Compares old and new databases

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
OLD_TABLE_LIST="vmware_table_list.txt"
VERIFICATION_REPORT="verification_report_$(date +%Y%m%d_%H%M%S).txt"

echo "Verifying database import..."
echo "=========================================="

# Check if old table list exists
if [ ! -f "$OLD_TABLE_LIST" ]; then
    echo "Warning: Old table list not found: $OLD_TABLE_LIST"
    echo "Skipping comparison, but will verify current database..."
fi

# Initialize report
echo "Database Verification Report" > $VERIFICATION_REPORT
echo "Generated: $(date)" >> $VERIFICATION_REPORT
echo "==========================================" >> $VERIFICATION_REPORT
echo "" >> $VERIFICATION_REPORT

# Get current table list
echo "Getting current table list..."
mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
SELECT TABLE_NAME 
FROM information_schema.TABLES 
WHERE TABLE_SCHEMA = '$DB_NAME' 
ORDER BY TABLE_NAME;
" -N > current_table_list.txt

CURRENT_COUNT=$(wc -l < current_table_list.txt)

echo "Current tables in database: $CURRENT_COUNT"
echo "" >> $VERIFICATION_REPORT
echo "Table Count: $CURRENT_COUNT" >> $VERIFICATION_REPORT
echo "" >> $VERIFICATION_REPORT

# Compare with old list if available
if [ -f "$OLD_TABLE_LIST" ]; then
    OLD_COUNT=$(wc -l < "$OLD_TABLE_LIST")
    echo "Old database tables: $OLD_COUNT"
    echo "Old Table Count: $OLD_COUNT" >> $VERIFICATION_REPORT
    
    # Find missing tables
    MISSING=$(comm -23 <(sort "$OLD_TABLE_LIST") <(sort current_table_list.txt))
    if [ ! -z "$MISSING" ]; then
        echo ""
        echo "⚠️  MISSING TABLES:" >> $VERIFICATION_REPORT
        echo "$MISSING" >> $VERIFICATION_REPORT
        echo ""
        echo "Missing tables found:"
        echo "$MISSING"
    else
        echo "✓ All tables from old database are present"
        echo "✓ All tables present" >> $VERIFICATION_REPORT
    fi
    
    # Find extra tables
    EXTRA=$(comm -13 <(sort "$OLD_TABLE_LIST") <(sort current_table_list.txt))
    if [ ! -z "$EXTRA" ]; then
        echo ""
        echo "Extra tables (not in old database):" >> $VERIFICATION_REPORT
        echo "$EXTRA" >> $VERIFICATION_REPORT
    fi
fi

# Get row counts for all tables
echo ""
echo "Getting row counts..."
echo "" >> $VERIFICATION_REPORT
echo "Table Row Counts:" >> $VERIFICATION_REPORT
echo "-----------------------------------" >> $VERIFICATION_REPORT
echo "Table Name | Row Count" >> $VERIFICATION_REPORT
echo "-----------------------------------" >> $VERIFICATION_REPORT

while IFS= read -r TABLE_NAME; do
    ROW_COUNT=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
        SELECT COUNT(*) FROM $TABLE_NAME;
    " -N 2>/dev/null || echo "ERROR")
    
    printf "%-40s | %s\n" "$TABLE_NAME" "$ROW_COUNT" >> $VERIFICATION_REPORT
    
    # Check for empty critical tables
    if [ "$ROW_COUNT" = "0" ] || [ "$ROW_COUNT" = "ERROR" ]; then
        case "$TABLE_NAME" in
            *Info|*InfoManager|*Object)
                echo "⚠️  WARNING: Critical table $TABLE_NAME has $ROW_COUNT rows" >> $VERIFICATION_REPORT
                ;;
        esac
    fi
done < current_table_list.txt

# Check critical InfoManager tables
echo "" >> $VERIFICATION_REPORT
echo "Critical InfoManager Tables Check:" >> $VERIFICATION_REPORT
echo "-----------------------------------" >> $VERIFICATION_REPORT

CRITICAL_TABLES=(
    "SwordInfo" "TrouserInfo" "SerumInfo" "VampireETCInfo"
    "ZoneInfo" "MonsterInfo" "ItemInfo"
)

for TABLE in "${CRITICAL_TABLES[@]}"; do
    EXISTS=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
        SELECT COUNT(*) FROM information_schema.TABLES 
        WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE';
    " -N 2>/dev/null || echo "0")
    
    if [ "$EXISTS" = "1" ]; then
        ROW_COUNT=$(mysql -u $MYSQL_USER -p$MYSQL_PASS -D $DB_NAME -e "
            SELECT COUNT(*) FROM $TABLE;
        " -N 2>/dev/null || echo "ERROR")
        echo "✓ $TABLE: $ROW_COUNT rows" >> $VERIFICATION_REPORT
    else
        echo "✗ $TABLE: MISSING" >> $VERIFICATION_REPORT
    fi
done

echo ""
echo "Verification report saved to: $VERIFICATION_REPORT"
echo ""
cat $VERIFICATION_REPORT

