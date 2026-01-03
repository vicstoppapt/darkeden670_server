#!/bin/bash
# Extract zone files from data.tar.gz
# Usage: ./extract_zone_files.sh [zone_name]
# Example: ./extract_zone_files.sh castle_hexserius

ZONE_NAME="${1:-castle_hexserius}"
TAR_FILE="data.tar.gz"
DATA_DIR="data"

if [ ! -f "$TAR_FILE" ]; then
    echo "ERROR: $TAR_FILE not found!"
    exit 1
fi

echo "=========================================="
echo "Extracting zone files for: $ZONE_NAME"
echo "=========================================="

# Create data directory if it doesn't exist
mkdir -p "$DATA_DIR"

# Extract files
echo "Extracting $ZONE_NAME.smp and $ZONE_NAME.ssi..."
tar -xzf "$TAR_FILE" "$DATA_DIR/$ZONE_NAME.smp" "$DATA_DIR/$ZONE_NAME.ssi" 2>/dev/null

if [ $? -eq 0 ]; then
    if [ -f "$DATA_DIR/$ZONE_NAME.smp" ] && [ -f "$DATA_DIR/$ZONE_NAME.ssi" ]; then
        echo "✓ Files extracted successfully!"
        echo ""
        echo "File details:"
        ls -lh "$DATA_DIR/$ZONE_NAME."*
        echo ""
        echo "File types:"
        file "$DATA_DIR/$ZONE_NAME."*
        echo ""
        echo "Verification:"
        echo "  SMP size: $(stat -c%s "$DATA_DIR/$ZONE_NAME.smp" 2>/dev/null || stat -f%z "$DATA_DIR/$ZONE_NAME.smp" 2>/dev/null) bytes"
        echo "  SSI size: $(stat -c%s "$DATA_DIR/$ZONE_NAME.ssi" 2>/dev/null || stat -f%z "$DATA_DIR/$ZONE_NAME.ssi" 2>/dev/null) bytes"
        
        # Check SMP file header
        SMP_HEADER=$(hexdump -n 20 -C "$DATA_DIR/$ZONE_NAME.smp" 2>/dev/null | head -1)
        if echo "$SMP_HEADER" | grep -q "MAP_"; then
            echo "  ✓ SMP file has correct MAP_ header"
        else
            echo "  ⚠ SMP file header may be invalid"
        fi
        
        # Check SSI file (should be at least 4 bytes for size field)
        SSI_SIZE=$(stat -c%s "$DATA_DIR/$ZONE_NAME.ssi" 2>/dev/null || stat -f%z "$DATA_DIR/$ZONE_NAME.ssi" 2>/dev/null)
        if [ "$SSI_SIZE" -ge 4 ]; then
            echo "  ✓ SSI file has correct size field (minimum 4 bytes)"
            if [ "$SSI_SIZE" -eq 4 ]; then
                echo "    (SSI file has 0 sectors - this is valid for zones with no static objects)"
            fi
        else
            echo "  ⚠ SSI file is too small (< 4 bytes)"
        fi
    else
        echo "✗ ERROR: Files not found in tar archive or extraction failed"
        echo ""
        echo "Available files in $TAR_FILE:"
        tar -tzf "$TAR_FILE" | grep -i "$ZONE_NAME" | head -10
        exit 1
    fi
else
    echo "✗ ERROR: Failed to extract files from $TAR_FILE"
    echo ""
    echo "Checking what's available in the tar file..."
    tar -tzf "$TAR_FILE" | grep -i "$ZONE_NAME" | head -10
    exit 1
fi

echo ""
echo "=========================================="
echo "Extraction complete!"
echo "=========================================="

