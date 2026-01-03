#!/bin/bash
# Extract clean zone files from zone_files_clean.tar.gz

DATA_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data"
ARCHIVE="$DATA_DIR/zone_files_clean.tar.gz"

echo "=========================================="
echo "Extracting Clean Zone Files"
echo "=========================================="
echo ""

if [ ! -f "$ARCHIVE" ]; then
    echo "✗ ERROR: zone_files_clean.tar.gz not found at: $ARCHIVE"
    exit 1
fi

echo "✓ Archive found: $ARCHIVE"
echo "  Size: $(ls -lh "$ARCHIVE" | awk '{print $5}')"
echo ""

# Check archive structure
echo "Checking archive structure..."
FIRST_FILE=$(tar -tzf "$ARCHIVE" | head -1)
echo "  First file in archive: $FIRST_FILE"
echo ""

# Create backup
BACKUP_DIR="$DATA_DIR.backup_$(date +%Y%m%d_%H%M%S)"
echo "Creating backup of current data directory..."
mkdir -p "$BACKUP_DIR"
cp -r "$DATA_DIR"/*.smp "$DATA_DIR"/*.ssi "$BACKUP_DIR/" 2>/dev/null
echo "✓ Backup created: $BACKUP_DIR"
echo ""

# Determine extraction path based on archive structure
if [[ "$FIRST_FILE" == data/* ]]; then
    echo "Archive contains 'data/' prefix - extracting to parent directory..."
    EXTRACT_TO="$(dirname "$DATA_DIR")"
    EXTRACT_PATH="data/"
elif [[ "$FIRST_FILE" == *.smp ]] || [[ "$FIRST_FILE" == *.ssi ]]; then
    echo "Archive contains files directly - extracting to data directory..."
    EXTRACT_TO="$DATA_DIR"
    EXTRACT_PATH="."
else
    echo "Unknown archive structure, extracting to data directory..."
    EXTRACT_TO="$DATA_DIR"
    EXTRACT_PATH="."
fi

echo "Extracting to: $EXTRACT_TO"
echo ""

# Extract files
echo "Extracting zone files..."
cd "$EXTRACT_TO"
tar -xzf "$ARCHIVE" --strip-components=1 2>&1 | tail -10

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Extraction successful!"
else
    echo ""
    echo "✗ Extraction failed!"
    exit 1
fi

# Fix permissions
echo "Setting file permissions..."
chmod 644 "$DATA_DIR"/*.smp "$DATA_DIR"/*.ssi 2>/dev/null
echo "✓ Permissions set"
echo ""

# Count extracted files
SMP_COUNT=$(find "$DATA_DIR" -maxdepth 1 -name "*.smp" | wc -l)
SSI_COUNT=$(find "$DATA_DIR" -maxdepth 1 -name "*.ssi" | wc -l)
echo "Files in data directory:"
echo "  .smp files: $SMP_COUNT"
echo "  .ssi files: $SSI_COUNT"
echo ""

# Test critical files
echo "Verifying critical zone files..."
CRITICAL_FILES=("castle_pentanus.smp" "castle_hexserius.smp" "castle_octavus.smp" "adam_new_e.smp")
ALL_OK=true

for file in "${CRITICAL_FILES[@]}"; do
    if [ -f "$DATA_DIR/$file" ]; then
        SIZE=$(stat -c%s "$DATA_DIR/$file" 2>/dev/null || echo "0")
        if [ "$SIZE" -gt 1000 ]; then
            echo "  ✓ $file: OK ($SIZE bytes)"
        else
            echo "  ✗ $file: Suspicious size ($SIZE bytes)"
            ALL_OK=false
        fi
    else
        echo "  ✗ $file: Missing"
        ALL_OK=false
    fi
done

echo ""
echo "=========================================="
if [ "$ALL_OK" = true ]; then
    echo "✓ Extraction Complete - Files Look Good!"
else
    echo "⚠️  Extraction Complete - Some Issues Detected"
fi
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Restart the gameserver"
echo "  2. Check if zones load correctly"
echo "  3. Run: ./scripts/diagnose/analyze_missing_zones.sh"
echo ""

