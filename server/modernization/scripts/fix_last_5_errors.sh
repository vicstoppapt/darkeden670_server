#!/bin/bash
# Script #17: Fix the last 5 errors

cd dev-workstation/src/Core/Gpackets/LS

echo "=== Fixing last 5 errors ==="

# Fix duplicate constructors - copy from base
for f in GCBloodBibleList GCBloodBibleSignInfo GCMyStoreInfo GCAddStoreItem GCChangeGearSlot; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GC|#include "../GC|g' "${f}.cpp"
        echo "  ✅ Fixed: $f"
    fi
done

echo ""
echo "=== Done! ==="

