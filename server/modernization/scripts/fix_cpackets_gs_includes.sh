#!/bin/bash
# Script to fix ALL include paths in Cpackets/GS directory
# Similar to Gpackets/GS fix

GS_DIR="dev-workstation/src/Core/Cpackets/GS"

echo "Fixing ALL include paths in Cpackets/GS directory..."
echo ""

cd "$GS_DIR" || exit 1

# Fix Core headers (need ../../)
find . -name "*.cpp" -type f -exec sed -i \
    -e 's|#include "../\(Assert\|Socket\|Types\|Exception\|RaceWarInfo\|LevelWarInfo\|GuildWarInfo\|Player\|PCSlayerInfo\|PCVampireInfo\|PCOustersInfo\|Properties\)\.h"|#include "../../\1.h"|g' \
    {} \;

# Fix gameserver/item headers (should be just Header.h, not ../Header.h)
# These are handled by Makefile include paths
find . -name "*.cpp" -type f -exec sed -i \
    -e 's|#include "\.\./\(Item\|ItemInfoManager\|Inventory\|AR\|SR\|SG\|SMG\|Belt\|OustersArmsband\|PetItem\|Creature\|GamePlayer\|Zone\|Guild\|GuildManager\|PCFinder\|QuickSlot\|PlayerCreature\|Slayer\|Vampire\|Ousters\)\.h"|#include "\1.h"|g' \
    {} \;

# Fix packet headers (CG, CL, etc.) - these should be ../X.h
find . -name "*.cpp" -type f -exec sed -i \
    -e 's|#include "\(CG[^"]*\.h\)"|#include "../\1"|g' \
    -e 's|#include "\(CL[^"]*\.h\)"|#include "../\1"|g' \
    {} \;

echo "Done fixing include paths!"
echo ""

