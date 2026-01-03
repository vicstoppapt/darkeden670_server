#!/bin/bash
# Check SMP file format to understand corruption issue

DATA_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data"

echo "Checking SMP file formats..."
echo ""

# Check corrupted files
echo "=== Corrupted Files ==="
for f in adam_new_e.smp castle_octavus.smp castle_pentanus.smp castle_hexserius.smp; do
    if [ -f "$DATA_DIR/$f" ]; then
        echo "$f:"
        xxd -l 16 "$DATA_DIR/$f" | head -1
        echo ""
    fi
done

# Find a valid file for comparison
echo "=== Finding Valid SMP File for Comparison ==="
for f in "$DATA_DIR"/*.smp; do
    if [ -f "$f" ]; then
        version_hex=$(xxd -p -l 4 "$f" | head -1)
        # Convert hex to decimal (little-endian interpretation)
        version_dec=$(printf "%d" "0x$version_hex" 2>/dev/null)
        if [ "$version_dec" -ge 1 ] && [ "$version_dec" -le 127 ] 2>/dev/null; then
            echo "Valid file found: $(basename "$f")"
            echo "First 16 bytes:"
            xxd -l 16 "$f" | head -1
            echo "Version (little-endian): $version_dec"
            echo ""
            break
        fi
    fi
done

