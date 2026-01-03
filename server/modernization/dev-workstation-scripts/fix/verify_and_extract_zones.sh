#!/bin/bash
# Script to verify archive integrity and properly extract zone files

ARCHIVE_PATH="/mnt/c/games/DarkEdenv670/server/dev-workstation/data.tar.gz"
DATA_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data"
TEST_DIR="/tmp/zone_extract_test"

echo "=========================================="
echo "Verifying Archive and Extracting Zone Files"
echo "=========================================="
echo ""

# Check archive exists
if [ ! -f "$ARCHIVE_PATH" ]; then
    echo "✗ ERROR: Archive not found at: $ARCHIVE_PATH"
    exit 1
fi

echo "✓ Archive found: $ARCHIVE_PATH"
echo "  Size: $(ls -lh "$ARCHIVE_PATH" | awk '{print $5}')"
echo ""

# Count files in archive
echo "Counting files in archive..."
SMP_COUNT=$(tar -tzf "$ARCHIVE_PATH" | grep '\.smp$' | wc -l)
SSI_COUNT=$(tar -tzf "$ARCHIVE_PATH" | grep '\.ssi$' | wc -l)
echo "  .smp files: $SMP_COUNT"
echo "  .ssi files: $SSI_COUNT"
echo ""

# Test extract a few critical files to verify they're not corrupted in archive
echo "Testing extraction of critical files..."
mkdir -p "$TEST_DIR"
cd "$TEST_DIR"

CRITICAL_FILES="castle_pentanus.smp castle_hexserius.smp castle_octavus.smp adam_new_e.smp"
EXTRACTED_OK=0
EXTRACTED_FAILED=0

for file in $CRITICAL_FILES; do
    # Extract from archive
    tar -xzf "$ARCHIVE_PATH" "data/$file" "data/${file%.smp}.ssi" 2>/dev/null
    
    if [ -f "data/$file" ]; then
        # Check file size
        FILE_SIZE=$(stat -c%s "data/$file" 2>/dev/null || echo "0")
        
        # Check first bytes (version length)
        VERSION_HEX=$(xxd -p -l 4 "data/$file" 2>/dev/null | head -1)
        if [ -n "$VERSION_HEX" ]; then
            # Convert to decimal (little-endian)
            # For hex "10000000", as little-endian 32-bit: bytes are 10 00 00 00 = 16 decimal
            # But we read it as hex string, need to handle byte order
            BYTE0=$(echo "$VERSION_HEX" | cut -c1-2)
            BYTE1=$(echo "$VERSION_HEX" | cut -c3-4)
            BYTE2=$(echo "$VERSION_HEX" | cut -c5-6)
            BYTE3=$(echo "$VERSION_HEX" | cut -c7-8)
            
            # Little-endian interpretation: lowest byte first
            VERSION_LE="0x${BYTE0}${BYTE1}${BYTE2}${BYTE3}"
            VERSION_DEC=$(printf "%d" "$VERSION_LE" 2>/dev/null || echo "0")
            
            # Also try as is (big-endian)
            VERSION_BE="0x$VERSION_HEX"
            VERSION_DEC_BE=$(printf "%d" "$VERSION_BE" 2>/dev/null || echo "0")
            
            # Valid range is 1-127
            if [ "$VERSION_DEC" -ge 1 ] && [ "$VERSION_DEC" -le 127 ] 2>/dev/null; then
                echo "  ✓ $file: OK (size: $FILE_SIZE bytes, version: $VERSION_DEC)"
                EXTRACTED_OK=$((EXTRACTED_OK + 1))
            elif [ "$VERSION_DEC_BE" -ge 1 ] && [ "$VERSION_DEC_BE" -le 127 ] 2>/dev/null; then
                echo "  ✓ $file: OK (size: $FILE_SIZE bytes, version: $VERSION_DEC_BE)"
                EXTRACTED_OK=$((EXTRACTED_OK + 1))
            else
                echo "  ✗ $file: CORRUPTED in archive (version: $VERSION_DEC or $VERSION_DEC_BE, size: $FILE_SIZE)"
                EXTRACTED_FAILED=$((EXTRACTED_FAILED + 1))
                echo "     First 16 bytes:"
                xxd -l 16 "data/$file" | head -1 | sed 's/^/     /'
            fi
        else
            echo "  ✗ $file: Cannot read (size: $FILE_SIZE bytes)"
            EXTRACTED_FAILED=$((EXTRACTED_FAILED + 1))
        fi
    else
        echo "  ✗ $file: NOT FOUND in archive"
        EXTRACTED_FAILED=$((EXTRACTED_FAILED + 1))
    fi
done

rm -rf "$TEST_DIR"

echo ""
echo "=========================================="
echo "Archive Test Results:"
echo "=========================================="
echo "  Files OK: $EXTRACTED_OK"
echo "  Files Corrupted/Missing: $EXTRACTED_FAILED"
echo ""

if [ $EXTRACTED_FAILED -eq 0 ]; then
    echo "✓ Archive appears to have valid files!"
    echo ""
    echo "Proceeding with full extraction..."
    echo ""
    
    # Create backup
    BACKUP_DIR="$DATA_DIR.backup_$(date +%Y%m%d_%H%M%S)"
    echo "Creating backup..."
    mkdir -p "$BACKUP_DIR"
    cp -r "$DATA_DIR"/* "$BACKUP_DIR/" 2>/dev/null
    echo "✓ Backup created: $BACKUP_DIR"
    echo ""
    
    # Extract all files
    echo "Extracting all zone files..."
    cd "$(dirname "$DATA_DIR")"
    tar -xzf "$ARCHIVE_PATH" -C "$(dirname "$DATA_DIR")" 2>&1 | tail -5
    
    # Fix permissions
    chmod 644 "$DATA_DIR"/*.smp "$DATA_DIR"/*.ssi 2>/dev/null
    
    echo ""
    echo "✓ Extraction complete!"
    echo ""
    echo "Files extracted to: $DATA_DIR"
else
    echo "✗ WARNING: Some files in archive appear corrupted!"
    echo ""
    echo "The archive may have been corrupted during transfer or creation."
    echo "You may need to:"
    echo "  1. Get a fresh copy of data.tar.gz from your original source"
    echo "  2. Or extract zone files directly from your original VM server"
    echo ""
    echo "However, we can still try extracting - some files might be OK."
    read -p "Continue with extraction anyway? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        # Create backup
        BACKUP_DIR="$DATA_DIR.backup_$(date +%Y%m%d_%H%M%S)"
        echo "Creating backup..."
        mkdir -p "$BACKUP_DIR"
        cp -r "$DATA_DIR"/* "$BACKUP_DIR/" 2>/dev/null
        echo "✓ Backup created: $BACKUP_DIR"
        echo ""
        
        # Extract all files
        echo "Extracting all zone files..."
        cd "$(dirname "$DATA_DIR")"
        tar -xzf "$ARCHIVE_PATH" -C "$(dirname "$DATA_DIR")" 2>&1 | tail -5
        
        # Fix permissions
        chmod 644 "$DATA_DIR"/*.smp "$DATA_DIR"/*.ssi 2>/dev/null
        
        echo ""
        echo "✓ Extraction complete (with potential issues)"
    else
        echo "Extraction cancelled."
        exit 1
    fi
fi

echo ""

