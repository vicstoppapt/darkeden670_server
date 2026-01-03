#!/bin/bash
# Comprehensive script to fix ALL remaining issues in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "=========================================="
echo "Fixing ALL remaining issues in Cpackets/GS"
echo "=========================================="

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix Core headers - should be ../../Header.h
CORE_HEADERS=("PCFinder.h" "CastleInfoManager.h")

for header in "${CORE_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./\.\./${header}\"|#include \"../../${header}\"|g" {} \;
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./${header}\"|#include \"../../${header}\"|g" {} \;
done

# Fix Gpackets headers - should be ../../Gpackets/GS/Header.h
GPACKETS_HEADERS=("GCGetOffMotorCycle.h")

for header in "${GPACKETS_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./${header}\"|#include \"../../Gpackets/GS/${header}\"|g" {} \;
done

# Fix Shape.h - need to find where it is
# Try gameserver/item first
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./Shape\.h"|#include "../../../server/gameserver/item/Shape.h"|g' {} \;

echo "Done fixing include paths!"

# Now check for missing header files and copy them if needed
echo ""
echo "Checking for missing header files..."

# Check and copy GCGetOffMotorCycle.h if needed
if [ ! -f "/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Gpackets/GS/GCGetOffMotorCycle.h" ] || [ ! -s "/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Gpackets/GS/GCGetOffMotorCycle.h" ]; then
    if [ -f "/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Gpackets/GCGetOffMotorCycle.h" ] && [ -s "/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Gpackets/GCGetOffMotorCycle.h" ]; then
        echo "Copying GCGetOffMotorCycle.h to GS..."
        cp /mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Gpackets/GCGetOffMotorCycle.h /mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Gpackets/GS/GCGetOffMotorCycle.h
    fi
fi

echo "Done checking header files!"

