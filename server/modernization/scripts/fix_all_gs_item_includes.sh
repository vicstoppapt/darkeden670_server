#!/bin/bash
# Script to fix ALL gameserver/item include paths in GS directory
# These should use Makefile include paths (just Header.h), not relative paths

GS_DIR="dev-workstation/src/Core/Gpackets/GS"

echo "Fixing ALL gameserver/item include paths in GS directory..."
echo ""

cd "$GS_DIR" || exit 1

# Fix all gameserver/item headers - should be just Header.h (not ../Header.h)
# These are handled by Makefile include paths: -I../../../../src/server/gameserver/item
find . -name "*.cpp" -type f -exec sed -i \
    -e 's|#include "\.\./Item\.h"|#include "Item.h"|g' \
    -e 's|#include "\.\./ItemInfoManager\.h"|#include "ItemInfoManager.h"|g' \
    -e 's|#include "\.\./Inventory\.h"|#include "Inventory.h"|g' \
    -e 's|#include "\.\./AR\.h"|#include "AR.h"|g' \
    -e 's|#include "\.\./SR\.h"|#include "SR.h"|g' \
    -e 's|#include "\.\./SG\.h"|#include "SG.h"|g' \
    -e 's|#include "\.\./SMG\.h"|#include "SMG.h"|g' \
    -e 's|#include "\.\./Belt\.h"|#include "Belt.h"|g' \
    -e 's|#include "\.\./OustersArmsband\.h"|#include "OustersArmsband.h"|g' \
    -e 's|#include "\.\./PetItem\.h"|#include "PetItem.h"|g' \
    {} \;

echo "Done fixing gameserver/item include paths!"
echo ""

