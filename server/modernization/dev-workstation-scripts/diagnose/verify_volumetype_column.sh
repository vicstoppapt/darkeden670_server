#!/bin/bash
# Script to verify VolumeType column exists and check its definition

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'

echo "=========================================="
echo "Verifying VolumeType Column"
echo "=========================================="
echo ""

# Check a few sample tables
TABLES=("WaterInfo" "OustersArmsbandInfo" "MixingItemInfo" "VampireRingInfo" "RingInfo")

for TABLE in "${TABLES[@]}"; do
    echo "Checking $TABLE:"
    
    # Check if table exists
    TABLE_EXISTS=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE';" -N 2>/dev/null | grep -v Warning)
    
    if [ "$TABLE_EXISTS" != "1" ]; then
        echo "  ✗ Table does not exist"
        continue
    fi
    
    # Check if VolumeType column exists
    COLUMN_INFO=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE, COLUMN_DEFAULT, COLUMN_TYPE FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE' AND COLUMN_NAME = 'VolumeType';" -N 2>/dev/null | grep -v Warning)
    
    if [ -z "$COLUMN_INFO" ]; then
        echo "  ✗ VolumeType column does NOT exist"
    else
        echo "  ✓ VolumeType column exists: $COLUMN_INFO"
        
        # Try a test query to see if it works
        TEST_QUERY=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "SELECT COUNT(*) as count FROM $TABLE WHERE VolumeType = 0 LIMIT 1;" -N 2>/dev/null | grep -v Warning)
        if [ -n "$TEST_QUERY" ]; then
            echo "    ✓ Test query successful (found $TEST_QUERY rows with VolumeType=0)"
        else
            echo "    ✗ Test query failed"
        fi
    fi
    echo ""
done

echo "=========================================="
echo "Verification Complete!"
echo "=========================================="

