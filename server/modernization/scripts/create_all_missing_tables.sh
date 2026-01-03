#!/bin/bash

# Script to create all missing tables for loginserver
# Extracts table definitions from reference SQL and creates them

REF_SQL="/mnt/c/games/DarkEdenv670/server-master/initdb/DARKEDEN.sql"
DB_USER="elcastle"
DB_PASS="elca005"
DB_NAME="DARKEDEN"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "Creating Missing Tables for DarkEden v670"
echo "=========================================="
echo ""

# List of tables that loginserver needs (from code analysis)
TABLES=(
    "ZoneInfo"
    "ZoneGroupInfo"
    "NonPKServerList"
    "LoginPayType"
)

# Function to extract and create a table
create_table() {
    local table_name="$1"
    
    echo "Processing: $table_name"
    
    # Check if table already exists
    if mysql -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" -e "SHOW TABLES LIKE '$table_name';" 2>/dev/null | grep -q "$table_name"; then
        echo "  ✅ Table $table_name already exists, skipping..."
        return 0
    fi
    
    # Extract table structure from reference SQL
    local temp_file="/tmp/create_${table_name}.sql"
    
    # Find the DROP TABLE statement and extract CREATE TABLE
    awk -v table="$table_name" '
    BEGIN { 
        in_table = 0 
        found_drop = 0
        bracket_count = 0
    }
    /DROP TABLE.*`'"$table_name"'`/ {
        found_drop = 1
        in_table = 1
        print "DROP TABLE IF EXISTS `" table "`;"
        next
    }
    found_drop == 1 && /CREATE TABLE.*`'"$table_name"'`/ {
        in_table = 1
        bracket_count = 0
    }
    in_table == 1 {
        print $0
        # Count brackets to know when CREATE TABLE ends
        for(i=1; i<=length($0); i++) {
            c = substr($0, i, 1)
            if (c == "(") bracket_count++
            if (c == ")") bracket_count--
        }
        # Stop after we see ENGINE= and bracket_count is balanced
        if (/ENGINE=/ && bracket_count == 0) {
            # Convert to modern format
            exit
        }
    }
    ' "$REF_SQL" > "$temp_file"
    
    # Convert to modern MySQL 8 format
    sed -i 's/ENGINE=InnoDB/ENGINE=MyISAM/g' "$temp_file"
    sed -i 's/DEFAULT CHARSET=latin1/DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' "$temp_file"
    sed -i 's/DEFAULT CHARSET=utf8/DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' "$temp_file"
    sed -i 's/DEFAULT CHARSET=utf8mb3/DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' "$temp_file"
    
    # Try to create the table
    if mysql -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" < "$temp_file" 2>/dev/null; then
        echo "  ✅ Created $table_name successfully"
        rm -f "$temp_file"
        return 0
    else
        echo "  ❌ Failed to create $table_name"
        echo "     Check: $temp_file"
        return 1
    fi
}

# Create tables
FAILED_TABLES=()
for table in "${TABLES[@]}"; do
    if ! create_table "$table"; then
        FAILED_TABLES+=("$table")
    fi
    echo ""
done

# Summary
echo "=========================================="
if [ ${#FAILED_TABLES[@]} -eq 0 ]; then
    echo "✅ All tables created successfully!"
else
    echo "⚠️  Some tables failed to create:"
    for table in "${FAILED_TABLES[@]}"; do
        echo "   - $table"
    done
fi
echo "=========================================="

