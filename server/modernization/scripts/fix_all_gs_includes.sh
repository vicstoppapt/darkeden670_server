#!/bin/bash
# Script to fix ALL include paths in GS directory
# Core headers: ../../Header.h
# Gameserver headers: Header.h (use Makefile include paths)

GS_DIR="dev-workstation/src/Core/Gpackets/GS"

echo "Fixing ALL include paths in GS directory..."
echo ""

cd "$GS_DIR" || exit 1

# Fix Core headers (need ../../)
find . -name "*.cpp" -type f -exec sed -i \
    -e 's|#include "../\(SlayerSkillInfo\|VampireSkillInfo\|OustersSkillInfo\|Assert\|Socket\|Types\|Exception\|RaceWarInfo\|LevelWarInfo\|GuildWarInfo\|Player\|PCSlayerInfo\|PCVampireInfo\|PCOustersInfo\|Properties\)\.h"|#include "../../\1.h"|g' \
    {} \;

# Fix gameserver/item headers (should be just Header.h, not ../Header.h)
# These are handled by Makefile include paths
find . -name "*.cpp" -type f -exec sed -i \
    -e 's|#include "\.\./\(Item\|ItemInfoManager\|Inventory\|AR\|SR\|SG\|SMG\|Belt\|OustersArmsband\|PetItem\)\.h"|#include "\1.h"|g' \
    {} \;

echo "Done fixing include paths!"
echo ""

