#!/bin/bash

# Quick script to create a table from reference SQL based on error message
# Usage: ./create_table_from_error.sh "Table 'DARKEDEN.TableName' doesn't exist"

if [ -z "$1" ]; then
    echo "Usage: $0 \"error message\""
    echo "Example: $0 \"Table 'DARKEDEN.ZoneInfo' doesn't exist\""
    exit 1
fi

# Extract table name from error message (works with both grep -P and grep -E)
TABLE_NAME=$(echo "$1" | grep -oE "Table '[^']+\\.[^']+'" | grep -oE "\\.[^']+'" | sed 's/^\.//' | sed "s/'$//" || echo "")

if [ -z "$TABLE_NAME" ]; then
    echo "Could not extract table name from error message"
    exit 1
fi

echo "Extracting table: $TABLE_NAME"

# Use the extract script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"$SCRIPT_DIR/extract_table_from_reference.sh" "$TABLE_NAME"

# Create the table
OUTPUT_FILE="create_${TABLE_NAME,,}_table.sql"
if [ -f "$OUTPUT_FILE" ]; then
    echo ""
    echo "Creating table..."
    mysql -u elcastle -pelca005 DARKEDEN < "$OUTPUT_FILE"
    echo "✅ Done!"
else
    echo "❌ Failed to extract table definition"
fi

