#!/bin/bash
# Script to fix ALL remaining include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing ALL remaining include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix Core headers that should be ../../Header.h
CORE_HEADERS=(
    "ZoneUtil.h" "PCFinder.h" "NPCInfo.h" "Guild.h" "NicknameBook.h"
    "PacketUtil.h" "GCUpdateInfo.h" "Properties.h" "GameServerInfoManager.h"
    "LoginServerManager.h" "EffectGhost.h" "CastleInfoManager.h"
    "PKZoneInfoManager.h" "SharedServerManager.h" "GuildManager.h"
    "BillingPlayerManager.h" "EventZoneInfo.h" "GDRLairManager.h"
    "DynamicZoneManager.h"
)

for header in "${CORE_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./${header}\"|#include \"../../${header}\"|g" {} \;
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./\.\./${header}\"|#include \"../../${header}\"|g" {} \;
done

# Fix Gpackets headers that should be ../../Gpackets/GS/Header.h
GPACKETS_HEADERS=(
    "GCSystemMessage.h" "GCNoticeEvent.h" "GCCreateItem.h" "GCDeleteInventoryItem.h"
)

for header in "${GPACKETS_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./${header}\"|#include \"../../Gpackets/GS/${header}\"|g" {} \;
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./\.\./${header}\"|#include \"../../Gpackets/GS/${header}\"|g" {} \;
done

# Fix gameserver headers that should be ../../../server/gameserver/Header.h
GAMESERVER_HEADERS=(
    "Slayer.h" "Vampire.h" "Ousters.h" "ItemUtil.h" "ContractOfBloodUtil.h"
    "VariableManager.h" "CreatureUtil.h" "ZoneInfoManager.h" "ZoneGroupManager.h"
)

for header in "${GAMESERVER_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./${header}\"|#include \"../../../server/gameserver/${header}\"|g" {} \;
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./\.\./${header}\"|#include \"../../../server/gameserver/${header}\"|g" {} \;
done

# Fix item headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\.\./\.\.\./\.\.\./server/gameserver/Relic\.h"|#include "../../../server/gameserver/item/Relic.h"|g' {} \;

# Fix skill headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\.\./\.\.\./\.\.\./server/gameserver/Skill\.h"|#include "../../../server/gameserver/skill/Skill.h"|g' {} \;

# Fix mission headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./mission/\([^"]*\)\.h"|#include "../../../server/gameserver/mission/\1.h"|g' {} \;

echo "Done fixing ALL remaining include paths!"

