#!/bin/bash
# Script #15: Fix the final 12 errors - Quick and final fix

cd dev-workstation/src/Core/Gpackets/LS

echo "=== Fixing final 12 errors ==="

# Fix duplicate constructors (10 files) - copy from base
echo "Fixing duplicate constructors..."
for f in GCLearnSkillReady GCMakeItemOK GCMakeItemFail GCMineExplosionOK1 GCMineExplosionOK2 GCMorph1 GCMorphVampire2 GCMove GCMorphSlayer2 GCMoveError; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GC|#include "../GC|g' "${f}.cpp"
        echo "  ✅ Fixed: $f"
    fi
done

# Remove implicit constructors (2 files)
echo "Removing implicit constructors..."
for f in GCLightning GCModifyInformation; do
    if [ -f "${f}.cpp" ]; then
        # Remove constructor definition
        sed -i '/^[[:space:]]*'"${f}"'::'"${f}"'()/,/^[[:space:]]*}[[:space:]]*$/d' "${f}.cpp"
        echo "  ✅ Removed implicit constructor: $f"
    fi
done

echo ""
echo "=== Done! ==="
echo "Ready to build!"

