#!/bin/bash
# Fix last remaining duplicate constructors

cd dev-workstation/src/Core/Gpackets/LS

# Files with duplicate constructors - copy from base
for f in GCHPRecoveryStartToSelf GCHPRecoveryStartToOthers GCKnockBack GCKnocksTargetBackOK1 GCKnocksTargetBackOK2 GCKnocksTargetBackOK4 GCKnocksTargetBackOK5 GCLearnSkillOK; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GC|#include "../GC|g' "${f}.cpp"
        echo "Fixed: $f"
    fi
done

# Remove implicit constructor from GCGlobalChat
if [ -f "GCGlobalChat.cpp" ]; then
    sed -i '/^[[:space:]]*GCGlobalChat::GCGlobalChat()/,/^[[:space:]]*}[[:space:]]*$/d' "GCGlobalChat.cpp"
    echo "Removed implicit constructor: GCGlobalChat"
fi

echo "Done!"

