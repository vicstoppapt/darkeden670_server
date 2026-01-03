#!/bin/bash
# Script to fix ALL final remaining include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing ALL final remaining include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix ZoneUtil.h - should be ../../../server/gameserver/ZoneUtil.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./ZoneUtil\.h"|#include "../../../server/gameserver/ZoneUtil.h"|g' {} \;

# Fix ZoneGroup.h - should be ../../../server/gameserver/ZoneGroup.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./ZoneGroup\.h"|#include "../../../server/gameserver/ZoneGroup.h"|g' {} \;

# Fix item headers - should be ../../../server/gameserver/item/Header.h
ITEM_HEADERS=("Belt.h" "BloodBible.h")

for header in "${ITEM_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./${header}\"|#include \"../../../server/gameserver/item/${header}\"|g" {} \;
done

echo "Done fixing ALL final remaining include paths!"

