#!/bin/bash
# Script to fix ALL remaining include paths in Cpackets/GS directory - FINAL VERSION

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing ALL remaining include paths in Cpackets/GS directory (FINAL)..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix all item headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./OustersArmsband\.h"|#include "../../../server/gameserver/item/OustersArmsband.h"|g' {} \;

# Fix all Gpackets headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCGetDamage\.h"|#include "../../Gpackets/GS/GCGetDamage.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCLearnSkillFailed\.h"|#include "../../Gpackets/GS/GCLearnSkillFailed.h"|g' {} \;

# Fix all Core headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./PCFinder\.h"|#include "../../PCFinder.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./PCVampireInfo3\.h"|#include "../../PCVampireInfo3.h"|g' {} \;

echo "Done fixing ALL remaining include paths!"

