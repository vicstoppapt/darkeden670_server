#!/bin/bash
# Script to fix ALL remaining include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing ALL remaining include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix WeatherManager.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./WeatherManager\.h"|#include "../../../server/gameserver/WeatherManager.h"|g' {} \;

# Fix Gpackets headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCAttack\.h"|#include "../../Gpackets/GS/GCAttack.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCMoveError\.h"|#include "../../Gpackets/GS/GCMoveError.h"|g' {} \;

# Fix Core headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./PCSlayerInfo3\.h"|#include "../../PCSlayerInfo3.h"|g' {} \;

# Fix gameserver headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./SkillUtil\.h"|#include "../../../server/gameserver/skill/SkillUtil.h"|g' {} \;

# Fix item headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./Sweeper\.h"|#include "../../../server/gameserver/item/Sweeper.h"|g' {} \;

echo "Done fixing ALL remaining include paths!"

