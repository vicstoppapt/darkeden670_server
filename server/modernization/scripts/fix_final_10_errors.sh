#!/bin/bash
# Script #16: Fix the final 10 errors

cd dev-workstation/src/Core/Gpackets/LS

echo "=== Fixing final 10 errors ==="

# Fix duplicate constructors - copy from base
echo "Fixing duplicate constructors..."
for f in GCAddressListVerify GCNicknameList GCAddNickname GCNicknameVerify GCGQuestStatusInfo GCGQuestStatusModify GCExecuteElement GCGQuestInventory GCGuildResponse; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GC|#include "../GC|g' "${f}.cpp"
        echo "  ✅ Fixed: $f"
    fi
done

# Remove implicit constructor
echo "Removing implicit constructor..."
if [ -f "GCAuthKey.cpp" ]; then
    sed -i '/^[[:space:]]*GCAuthKey::GCAuthKey()/,/^[[:space:]]*}[[:space:]]*$/d' "GCAuthKey.cpp"
    echo "  ✅ Removed implicit constructor: GCAuthKey"
fi

echo ""
echo "=== Done! ==="

