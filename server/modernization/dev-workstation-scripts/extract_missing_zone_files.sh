#!/bin/bash
# Extract zone files for zones 1205 and 1206 from data.tar.gz

ZONE_1205="castle_pentanus"
ZONE_1206="castle_hexserius"
TAR_FILE="data.tar.gz"
DATA_DIR="data"

if [ ! -f "$TAR_FILE" ]; then
    echo "ERROR: $TAR_FILE not found!"
    exit 1
fi

echo "=========================================="
echo "Extracting zone files for zones 1205 and 1206"
echo "=========================================="

# Create data directory if it doesn't exist
mkdir -p "$DATA_DIR"

# Extract zone 1205 (castle_pentanus)
echo "Extracting $ZONE_1205.smp and $ZONE_1205.ssi..."
tar -xzf "$TAR_FILE" "$DATA_DIR/$ZONE_1205.smp" "$DATA_DIR/$ZONE_1205.ssi" 2>/dev/null

if [ $? -eq 0 ]; then
    if [ -f "$DATA_DIR/$ZONE_1205.smp" ] && [ -f "$DATA_DIR/$ZONE_1205.ssi" ]; then
        echo "✓ $ZONE_1205 files extracted successfully!"
        ls -lh "$DATA_DIR/$ZONE_1205."*
    else
        echo "✗ Failed to extract $ZONE_1205 files"
    fi
fi

# Extract zone 1206 (castle_hexserius)
echo ""
echo "Extracting $ZONE_1206.smp and $ZONE_1206.ssi..."
tar -xzf "$TAR_FILE" "$DATA_DIR/$ZONE_1206.smp" "$DATA_DIR/$ZONE_1206.ssi" 2>/dev/null

if [ $? -eq 0 ]; then
    if [ -f "$DATA_DIR/$ZONE_1206.smp" ] && [ -f "$DATA_DIR/$ZONE_1206.ssi" ]; then
        echo "✓ $ZONE_1206 files extracted successfully!"
        ls -lh "$DATA_DIR/$ZONE_1206."*
    else
        echo "✗ Failed to extract $ZONE_1206 files"
    fi
fi

echo ""
echo "=========================================="
echo "Verification:"
echo "=========================================="
echo ""
echo "Zone 1205 ($ZONE_1205):"
if [ -f "$DATA_DIR/$ZONE_1205.smp" ]; then
    echo "  ✓ $ZONE_1205.smp exists ($(stat -c%s "$DATA_DIR/$ZONE_1205.smp" 2>/dev/null || stat -f%z "$DATA_DIR/$ZONE_1205.smp" 2>/dev/null) bytes)"
else
    echo "  ✗ $ZONE_1205.smp NOT FOUND"
fi
if [ -f "$DATA_DIR/$ZONE_1205.ssi" ]; then
    echo "  ✓ $ZONE_1205.ssi exists ($(stat -c%s "$DATA_DIR/$ZONE_1205.ssi" 2>/dev/null || stat -f%z "$DATA_DIR/$ZONE_1205.ssi" 2>/dev/null) bytes)"
else
    echo "  ✗ $ZONE_1205.ssi NOT FOUND"
fi

echo ""
echo "Zone 1206 ($ZONE_1206):"
if [ -f "$DATA_DIR/$ZONE_1206.smp" ]; then
    echo "  ✓ $ZONE_1206.smp exists ($(stat -c%s "$DATA_DIR/$ZONE_1206.smp" 2>/dev/null || stat -f%z "$DATA_DIR/$ZONE_1206.smp" 2>/dev/null) bytes)"
else
    echo "  ✗ $ZONE_1206.smp NOT FOUND"
fi
if [ -f "$DATA_DIR/$ZONE_1206.ssi" ]; then
    echo "  ✓ $ZONE_1206.ssi exists ($(stat -c%s "$DATA_DIR/$ZONE_1206.ssi" 2>/dev/null || stat -f%z "$DATA_DIR/$ZONE_1206.ssi" 2>/dev/null) bytes)"
else
    echo "  ✗ $ZONE_1206.ssi NOT FOUND"
fi

echo ""
echo "=========================================="
echo "Done!"
echo "=========================================="

