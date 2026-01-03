#!/bin/bash
# Script #21: Fix remaining CG and LC packet implementations

cd dev-workstation/src/Core

echo "=== Fixing remaining CG and LC packet implementations ==="

# Fix Cpackets/LS - CG packets with missing vtables/constructors
cd Cpackets/LS

CG_PACKETS=(
    "CGWhisper"
    "CGSetSlayerHotKey"
    "CGSetVampireHotKey"
    "CGSelectPortal"
    "CGMouseToStash"
    "CGStashToMouse"
    "CGStashList"
    "CGStashDeposit"
    "CGStashWithdraw"
    "CGStashRequestBuy"
    "CGTradePrepare"
    "CGTradeAddItem"
    "CGTradeRemoveItem"
    "CGTradeMoney"
    "CGTradeFinish"
    "CGSkillToObject"
    "CGSkillToSelf"
)

for f in "${CG_PACKETS[@]}"; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "CG|#include "../CG|g' "${f}.cpp"
        sed -i 's|^#include "CL|#include "../CL|g' "${f}.cpp"
        echo "  Fixed: $f"
    fi
done

# Fix Lpackets/LS - LC packets
cd ../../Lpackets/LS

LC_PACKETS=(
    "LCVersionCheckError"
    "LCServerList"
    "LCWorldList"
)

for f in "${LC_PACKETS[@]}"; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "LC|#include "../LC|g' "${f}.cpp"
        sed -i 's|^#include "LG|#include "../LG|g' "${f}.cpp"
        echo "  Fixed: $f"
    fi
done

echo ""
echo "=== Done! ==="

