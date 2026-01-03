#!/bin/bash
# Script to fix remaining errors in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing remaining errors in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix Gpackets headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCRemoveEffect\.h"|#include "../../Gpackets/GS/GCRemoveEffect.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCDeleteObject\.h"|#include "../../Gpackets/GS/GCDeleteObject.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCLearnSkillReady\.h"|#include "../../Gpackets/GS/GCLearnSkillReady.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCCannotUse\.h"|#include "../../Gpackets/GS/GCCannotUse.h"|g' {} \;

# Fix Core headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./PCFinder\.h"|#include "../../PCFinder.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./DB\.h"|#include "../../../server/database/DB.h"|g' {} \;

# Fix effect headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./EffectSquallyBarrier2\.h"|#include "../../../server/gameserver/skill/EffectSquallyBarrier2.h"|g' {} \;

echo "Done fixing remaining errors!"

