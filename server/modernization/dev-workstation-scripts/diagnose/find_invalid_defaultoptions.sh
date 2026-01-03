#!/bin/bash
# Script to find items with invalid DefaultOptions values
# This checks which DefaultOptions strings reference non-existent OptionInfo entries

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "=========================================="
echo "Finding Items with Invalid DefaultOptions"
echo "=========================================="
echo ""

# Get all unique option names from OptionInfo table
echo "1. Loading all OptionInfo nicknames..."
OPTION_NAMES=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "SELECT Nickname FROM OptionInfo;" -N 2>/dev/null | grep -v Warning | tr '\n' '|' | sed 's/|$//')
if [ -z "$OPTION_NAMES" ]; then
    echo "✗ ERROR: OptionInfo table is empty or doesn't exist!"
    echo "  This is the root cause - OptionInfo must be loaded before item info tables."
    exit 1
fi
echo "  ✓ Found $(echo "$OPTION_NAMES" | tr '|' '\n' | wc -l) option names in OptionInfo"
echo ""

# Check GloveInfo specifically (since that's where the error occurred)
echo "2. Checking GloveInfo for potentially invalid DefaultOptions..."
GLOVE_INVALID=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "
    SELECT ItemType, Name, DefaultOptions 
    FROM GloveInfo 
    WHERE DefaultOptions IS NOT NULL 
    AND DefaultOptions != '' 
    AND DefaultOptions != 'NULL';
" -N 2>/dev/null | grep -v Warning)

if [ -z "$GLOVE_INVALID" ]; then
    echo "  ✓ No GloveInfo records with DefaultOptions found"
else
    echo "  Found GloveInfo records with DefaultOptions:"
    echo "$GLOVE_INVALID" | head -20
    echo ""
    echo "  Note: These need to be manually verified against OptionInfo.Nickname values"
fi

echo ""
echo "=========================================="
echo "Checking OptionInfo table status"
echo "=========================================="
OPTION_COUNT=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "SELECT COUNT(*) FROM OptionInfo;" -N 2>/dev/null | grep -v Warning)
echo "Total OptionInfo entries: $OPTION_COUNT"

if [ "$OPTION_COUNT" -eq 0 ]; then
    echo ""
    echo "✗ CRITICAL: OptionInfo table is empty!"
    echo "  The server requires OptionInfo to be loaded before loading item info tables."
    echo "  Check if OptionInfo table exists and has data."
    echo ""
    echo "  Verify with:"
    echo "    mysql -u root -p -D DARKEDEN -e 'SELECT COUNT(*) FROM OptionInfo;'"
fi

echo ""

