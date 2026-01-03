#!/bin/bash

# Script to extract a table definition from reference SQL
# Usage: ./extract_table_from_reference.sh TableName [output_file]

TABLE_NAME="$1"
OUTPUT_FILE="${2:-create_${TABLE_NAME,,}_table.sql}"
REF_SQL="/mnt/c/games/DarkEdenv670/server-master/initdb/DARKEDEN.sql"

if [ -z "$TABLE_NAME" ]; then
    echo "Usage: $0 TableName [output_file]"
    echo "Example: $0 ZoneInfo"
    exit 1
fi

echo "Extracting table: $TABLE_NAME"
echo "Output file: $OUTPUT_FILE"

# Extract the CREATE TABLE statement and structure
# This will extract from DROP TABLE to end of CREATE TABLE
awk -v table="$TABLE_NAME" '
BEGIN { 
    in_table = 0 
    found_drop = 0
    bracket_count = 0
}
/DROP TABLE.*`'"$TABLE_NAME"'`/ {
    found_drop = 1
    in_table = 1
    print "-- Create " table " table extracted from reference SQL"
    print "-- Auto-generated script"
    print ""
    print $0
    next
}
found_drop == 1 && /CREATE TABLE.*`'"$TABLE_NAME"'`/ {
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
        exit
    }
}
' "$REF_SQL" > "$OUTPUT_FILE"

# Convert to modern MySQL 8 compatible format
sed -i 's/ENGINE=InnoDB/ENGINE=MyISAM/g' "$OUTPUT_FILE"
sed -i 's/ENGINE=MyISAM DEFAULT CHARSET=latin1/ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' "$OUTPUT_FILE"
sed -i 's/ENGINE=MyISAM DEFAULT CHARSET=utf8/ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' "$OUTPUT_FILE"

echo "✅ Extracted to: $OUTPUT_FILE"
echo ""
echo "Note: This extracts the structure only. Data INSERT statements are not included."
echo "      You may need to add data INSERT statements manually if needed."

