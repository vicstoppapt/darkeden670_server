#!/bin/bash
# Script to fix final batch of include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing final batch of include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix Gpackets headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCAddNewItemToZone\.h"|#include "../../Gpackets/GS/GCAddNewItemToZone.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCDeleteandPickUpOK\.h"|#include "../../Gpackets/GS/GCDeleteandPickUpOK.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCLearnSkillOK\.h"|#include "../../Gpackets/GS/GCLearnSkillOK.h"|g' {} \;

# Fix Core headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./PCFinder\.h"|#include "../../PCFinder.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./PCOustersInfo3\.h"|#include "../../PCOustersInfo3.h"|g' {} \;

# Fix effect headers - should be in gameserver/skill or gameserver
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./EffectReloadTimer\.h"|#include "../../../server/gameserver/skill/EffectReloadTimer.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./EffectSquallyBarrier1\.h"|#include "../../../server/gameserver/skill/EffectSquallyBarrier1.h"|g' {} \;

echo "Done fixing final batch of include paths!"

