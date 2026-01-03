#!/bin/bash
# Script #26: Fix GG and GS packet implementations in LS directory

cd dev-workstation/src/Core/Gpackets/LS

echo "=== Fixing GG and GS packet implementations ==="

# Function to copy and fix includes
copy_and_fix() {
    local src=$1
    local dst=$2
    
    if [ -f "$src" ] && [ -s "$src" ]; then
        if [ ! -f "$dst" ] || [ ! -s "$dst" ]; then
            cp "$src" "$dst"
            # Fix includes
            sed -i 's|^#include "GG|#include "../GG|g' "$dst"
            sed -i 's|^#include "GS|#include "../GS|g' "$dst"
            sed -i 's|^#include "Datagram|#include "../Datagram|g' "$dst"
            sed -i 's|^#include "Packet|#include "../Packet|g' "$dst"
            sed -i 's|^#include "Socket|#include "../Socket|g' "$dst"
            sed -i 's|^#include "Assert|#include "../../Assert|g' "$dst"
            echo "  ✓ Copied: $(basename $dst)"
            return 0
        fi
    fi
    return 1
}

count=0

# Fix GG packets
echo "Fixing GG packets..."
for f in ../GG*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp"; then
            ((count++))
        fi
    fi
done

# Fix GS packets
echo "Fixing GS packets..."
for f in ../GS*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp"; then
            ((count++))
        fi
    fi
done

echo ""
echo "=== Done! Fixed $count files ==="

