#!/bin/bash
# Script to analyze which zones are missing/corrupted based on server warnings

DB_NAME="DARKEDEN"
MYSQL_USER="root"
MYSQL_PASS='c547vk92b1ELV"'
DATA_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data"
CONF_FILE="/mnt/c/games/DarkEdenv670/server/dev-workstation/conf/gameserver.conf"

echo "=========================================="
echo "Analyzing Missing/Corrupted Zones"
echo "=========================================="
echo ""

# Extract HomePath from config
HOME_PATH=$(grep -E "^HomePath\s*:" "$CONF_FILE" | awk '{print $3}')
if [ -z "$HOME_PATH" ]; then
    echo "ERROR: HomePath not found in $CONF_FILE"
    exit 1
fi

DATA_DIR="$HOME_PATH/data"
echo "Data directory: $DATA_DIR"
echo ""

# Zones mentioned in the warnings
MISSING_ZONES=(13 31 32 33 34 41 42 43 44 51 52 53 54 61 62 63 64 71 72 73 81 91 92 93 94 1001 1002 1008 1010 1111 1112 1113 1124 1126 1201 1202 1203 1204 1205 1206 1322 1323)

echo "Checking zones that server reported as missing:"
echo ""

MISSING_FILES=0
CORRUPTED_FILES=0
EXISTING_FILES=0

for ZONE_ID in "${MISSING_ZONES[@]}"; do
    # Get zone info from database
    ZONE_INFO=$(mysql -u "$MYSQL_USER" -p"$MYSQL_PASS" -D "$DB_NAME" -e "
        SELECT ZoneID, SmpFileName, SSIFilename 
        FROM ZoneInfo 
        WHERE ZoneID = $ZONE_ID;
    " -N 2>/dev/null | grep -v Warning)
    
    if [ -z "$ZONE_INFO" ]; then
        echo "⚠️  Zone $ZONE_ID: Not found in database"
        continue
    fi
    
    # Extract filenames (ZoneID, SmpFileName, SSIFilename)
    ZONE_ARRAY=($ZONE_INFO)
    SMP_FILE=$(echo "${ZONE_ARRAY[1]}" | tr '[:upper:]' '[:lower:]')
    SSI_FILE=$(echo "${ZONE_ARRAY[2]}" | tr '[:upper:]' '[:lower:]')
    
    SMP_PATH="$DATA_DIR/$SMP_FILE"
    SSI_PATH="$DATA_DIR/$SSI_FILE"
    
    echo "Zone $ZONE_ID: ${ZONE_ARRAY[1]} / ${ZONE_ARRAY[2]}"
    
    # Check SMP file
    if [ ! -f "$SMP_PATH" ]; then
        echo "  ✗ SMP file MISSING: $SMP_FILE"
        MISSING_FILES=$((MISSING_FILES + 1))
    elif [ ! -r "$SMP_PATH" ]; then
        echo "  ✗ SMP file NOT READABLE: $SMP_FILE"
        MISSING_FILES=$((MISSING_FILES + 1))
    else
        # Check if file might be corrupted by checking version length
        VERSION_LEN_HEX=$(xxd -p -l 4 "$SMP_PATH" 2>/dev/null | head -1)
        if [ -n "$VERSION_LEN_HEX" ]; then
            VERSION_LEN=$(printf "%d" "0x$VERSION_LEN_HEX" 2>/dev/null)
            if (( VERSION_LEN >= 1 && VERSION_LEN <= 127 )) 2>/dev/null; then
                echo "  ✓ SMP file OK: $SMP_FILE ($(stat -c%s "$SMP_PATH" 2>/dev/null || echo "?") bytes)"
                EXISTING_FILES=$((EXISTING_FILES + 1))
            else
                echo "  ✗ SMP file CORRUPTED: $SMP_FILE (invalid version length: $VERSION_LEN)"
                CORRUPTED_FILES=$((CORRUPTED_FILES + 1))
            fi
        else
            echo "  ✗ SMP file CORRUPTED: $SMP_FILE (cannot read version length)"
            CORRUPTED_FILES=$((CORRUPTED_FILES + 1))
        fi
    fi
    
    # Check SSI file
    if [ ! -f "$SSI_PATH" ]; then
        echo "  ✗ SSI file MISSING: $SSI_FILE"
        MISSING_FILES=$((MISSING_FILES + 1))
    elif [ ! -r "$SSI_PATH" ]; then
        echo "  ✗ SSI file NOT READABLE: $SSI_FILE"
        MISSING_FILES=$((MISSING_FILES + 1))
    else
        echo "  ✓ SSI file OK: $SSI_FILE ($(stat -c%s "$SSI_PATH" 2>/dev/null || echo "?") bytes)"
    fi
    echo ""
done

echo "=========================================="
echo "Summary:"
echo "=========================================="
echo "  Missing files: $MISSING_FILES"
echo "  Corrupted files: $CORRUPTED_FILES"
echo "  Existing OK files: $EXISTING_FILES"
echo ""

if [ $MISSING_FILES -gt 0 ] || [ $CORRUPTED_FILES -gt 0 ]; then
    echo "ACTION REQUIRED:"
    echo "  1. Re-extract data.tar.gz to restore missing/corrupted files"
    echo "  2. Or copy files from original VM server"
    echo ""
    echo "Re-extract command:"
    echo "  cd /mnt/c/games/DarkEdenv670/server/dev-workstation"
    echo "  tar -xzf data.tar.gz -C data/ --overwrite"
fi

echo ""

