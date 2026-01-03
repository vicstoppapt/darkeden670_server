#!/bin/bash
# Script to fix zone file issues by re-extracting from archive or identifying corruption

DATA_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data"
ARCHIVE_PATH="/mnt/c/games/DarkEdenv670/server/dev-workstation/data.tar.gz"

echo "=========================================="
echo "Zone File Fix Script"
echo "=========================================="
echo ""

# Check if archive exists
if [ ! -f "$ARCHIVE_PATH" ]; then
    echo "⚠️  WARNING: data.tar.gz not found at: $ARCHIVE_PATH"
    echo ""
    echo "Options:"
    echo "  1. Place data.tar.gz in the server directory"
    echo "  2. Copy missing/corrupted zone files from your original VM server"
    echo ""
    echo "The following files need to be restored:"
    echo ""
    exit 1
fi

echo "Archive found: $ARCHIVE_PATH"
echo ""

# Create backup of current data directory
BACKUP_DIR="$DATA_DIR.backup_$(date +%Y%m%d_%H%M%S)"
echo "Creating backup of current data directory..."
mkdir -p "$BACKUP_DIR"
cp -r "$DATA_DIR"/* "$BACKUP_DIR/" 2>/dev/null
echo "✓ Backup created at: $BACKUP_DIR"
echo ""

# Extract archive (overwrite existing files)
echo "Extracting zone files from archive..."
if tar -xzf "$ARCHIVE_PATH" -C "$DATA_DIR" 2>&1; then
    echo "✓ Extraction completed"
else
    echo "✗ Extraction failed!"
    exit 1
fi

echo ""

# Verify permissions
echo "Setting file permissions..."
chmod 644 "$DATA_DIR"/*.smp "$DATA_DIR"/*.ssi 2>/dev/null
echo "✓ Permissions set"
echo ""

echo "=========================================="
echo "Extraction Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Restart the gameserver"
echo "  2. Check if zones load correctly"
echo "  3. If files are still corrupted, you may need to:"
echo "     - Re-download/copy data.tar.gz from original source"
echo "     - Or copy files directly from original VM server using binary-safe transfer (scp/rsync)"
echo ""

