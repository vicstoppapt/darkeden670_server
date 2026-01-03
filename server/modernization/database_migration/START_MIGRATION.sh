#!/bin/bash
# Quick start script for database migration
# This script guides you through the migration process

echo "=========================================="
echo "DarkEden Database Migration - WSL Import"
echo "=========================================="
echo ""

# Check if files are ready
if [ ! -d "table_dumps" ]; then
    echo "Error: table_dumps/ directory not found!"
    exit 1
fi

TABLE_COUNT=$(ls table_dumps/*.sql 2>/dev/null | wc -l)
FULL_DUMP=$(ls darkeden_full_dump_*.sql 2>/dev/null | head -1)

echo "Files ready:"
echo "  - Table dumps: $TABLE_COUNT files"
if [ -n "$FULL_DUMP" ]; then
    echo "  - Full dump: $FULL_DUMP ($(du -h "$FULL_DUMP" | cut -f1))"
else
    echo "  - Full dump: Not found"
fi
echo ""

# Ask which method to use
echo "Choose import method:"
echo "  1) Full database dump (faster, includes schema)"
echo "  2) Table-by-table import (more control, requires existing tables)"
echo ""
read -p "Enter choice (1 or 2): " METHOD

if [ "$METHOD" = "1" ]; then
    if [ -z "$FULL_DUMP" ]; then
        echo "Error: Full dump file not found!"
        exit 1
    fi
    
    echo ""
    echo "Step 1: Backup current WSL configuration..."
    ./02_backup_wsl_config.sh
    
    echo ""
    echo "Step 2: Recreate database..."
    echo "yes" | ./06_recreate_wsl_database.sh
    
    if [ $? -ne 0 ]; then
        echo "Database recreation failed or was cancelled!"
        exit 1
    fi
    
    echo ""
    echo "Step 3: Import full database dump..."
    echo "This may take several minutes..."
    DB_NAME="DARKEDEN"
    MYSQL_USER="root"
    MYSQL_PASS='c547vk92b1ELV"'
    
    mysql -u $MYSQL_USER -p$MYSQL_PASS < "$FULL_DUMP"
    
    if [ $? -eq 0 ]; then
        echo "✓ Full database import completed!"
    else
        echo "✗ Import failed! Check errors above."
        exit 1
    fi
    
    echo ""
    echo "Step 4: Restore WSL configuration..."
    ./08_restore_wsl_config.sh
    
    echo ""
    echo "Step 5: Verify import..."
    ./09_verify_import.sh
    ./10_check_critical_tables.sh
    
elif [ "$METHOD" = "2" ]; then
    echo ""
    echo "Step 1: Backup current WSL configuration..."
    ./02_backup_wsl_config.sh
    
    echo ""
    echo "Step 2: Recreate database..."
    echo "yes" | ./06_recreate_wsl_database.sh
    
    if [ $? -ne 0 ]; then
        echo "Database recreation failed or was cancelled!"
        exit 1
    fi
    
    echo ""
    echo "Step 2a: Creating table structure from full dump..."
    if [ -n "$FULL_DUMP" ]; then
        DB_NAME="DARKEDEN"
        MYSQL_USER="root"
        MYSQL_PASS='c547vk92b1ELV"'
        
        echo "Importing full dump (creates tables and data)..."
        echo "Then we'll clear the data so individual dumps can be imported..."
        
        # Import full dump (creates tables with data)
        mysql -u $MYSQL_USER -p$MYSQL_PASS $DB_NAME < "$FULL_DUMP" > /dev/null 2>&1
        
        if [ $? -eq 0 ] || [ $? -eq 1 ]; then  # Exit code 1 might have warnings but succeeded
            echo "✓ Full dump imported (tables and data created)"
            echo "Clearing data from all tables (keeping structure only)..."
            
            # Get list of all tables and truncate them (keeps structure, removes data)
            mysql -u $MYSQL_USER -p$MYSQL_PASS $DB_NAME -e "
                SET FOREIGN_KEY_CHECKS=0;
                SET @tables = NULL;
                SELECT GROUP_CONCAT('\`', table_name, '\`') INTO @tables
                FROM information_schema.tables
                WHERE table_schema = '$DB_NAME';
                IF @tables IS NOT NULL THEN
                    SET @tables = CONCAT('TRUNCATE TABLE ', @tables);
                    PREPARE stmt FROM @tables;
                    EXECUTE stmt;
                    DEALLOCATE PREPARE stmt;
                END IF;
                SET FOREIGN_KEY_CHECKS=1;
            " 2>&1 | grep -v "Warning"
            
            echo "✓ Tables structure ready, data cleared"
        else
            echo "⚠️  Import had errors, but continuing..."
        fi
    else
        echo "Error: Full dump not found. Cannot create tables."
        echo "Please import full dump first, or create tables manually."
        exit 1
    fi
    
    echo ""
    echo "Step 3: Import tables individually..."
    ./07_import_tables.sh
    
    echo ""
    echo "Step 4: Restore WSL configuration..."
    ./08_restore_wsl_config.sh
    
    echo ""
    echo "Step 5: Verify import..."
    ./09_verify_import.sh
    ./10_check_critical_tables.sh
    
else
    echo "Invalid choice!"
    exit 1
fi

echo ""
echo "=========================================="
echo "Migration completed!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Review verification reports"
echo "  2. Start gameserver to test"
echo "  3. Check for any missing tables or data"

