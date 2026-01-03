#!/bin/bash
# Script to fix final include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing final include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix PlayerCreature.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./PlayerCreature\.h"|#include "../../../server/gameserver/PlayerCreature.h"|g' {} \;

# Fix GCSystemMessage.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./GCSystemMessage\.h"|#include "../../Gpackets/GS/GCSystemMessage.h"|g' {} \;

# Fix GCNoticeEvent.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCNoticeEvent\.h"|#include "../../Gpackets/GS/GCNoticeEvent.h"|g' {} \;

# Fix CreatureUtil.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./CreatureUtil\.h"|#include "../../../server/gameserver/CreatureUtil.h"|g' {} \;

# Fix Relic.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\.\./\.\.\./\.\.\./server/gameserver/Relic\.h"|#include "../../../server/gameserver/item/Relic.h"|g' {} \;

# Fix Skill.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\.\./\.\.\./\.\.\./server/gameserver/Skill\.h"|#include "../../../server/gameserver/skill/Skill.h"|g' {} \;

# Fix GCCastingSkill.h -> CGCastingSkill.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCCastingSkill\.h"|#include "../CGCastingSkill.h"|g' {} \;

echo "Done fixing final include paths!"

