#!/bin/bash
# Fix remaining include paths in Cpackets/GS systematically

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing remaining includes in Cpackets/GS..."

cd "$CPACKETS_GS_DIR" || exit 1

# Fix common patterns
# Gameserver item headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./item/\([^"]*\)"|#include "../../../server/gameserver/item/\1"|g' {} \;

# Gameserver skill headers  
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./skill/\([^"]*\)"|#include "../../../server/gameserver/skill/\1"|g' {} \;

# Gameserver war headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./war/\([^"]*\)"|#include "../../../server/gameserver/war/\1"|g' {} \;

# Gameserver mission headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./mission/\([^"]*\)"|#include "../../../server/gameserver/mission/\1"|g' {} \;

# Gameserver ctf headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./ctf/\([^"]*\)"|#include "../../../server/gameserver/ctf/\1"|g' {} \;

# Core headers that should be in gameserver
GAMESERVER_HEADERS=(
    "EffectShutDown.h" "NPC.h" "RelicUtil.h" "CombatInfoManager.h" "ClientManager.h"
    "OptionInfo.h" "MonsterManager.h" "PCManager.h" "StringPool.h" "GoodsInventory.h"
    "UniqueItemManager.h" "MasterLairManager.h" "EventManager.h" "EventReloadInfo.h"
    "ShrineInfoManager.h" "EffectLoud.h" "EffectMute.h" "LevelWarManager.h"
    "LogNameManager.h" "PKZoneInfoManager.h" "GameServerGroupInfoManager.h"
    "GuildUnion.h" "DynamicZoneManager.h" "DynamicZoneGroup.h" "DynamicZoneScriptGroup.h"
    "DynamicZone.h" "DynamicZoneScript.h" "DynamicZoneInfo.h" "GQuestManager.h"
    "EffectDeleteItem.h" "MikllizzLairManager.h" "EventSurvivalZoneManager.h" "PetTypeInfo.h"
    "EffectCastingTrap.h" "SiegeManager.h"
)

for header in "${GAMESERVER_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"\.\./${header}\"|#include \"../../../server/gameserver/${header}\"|g" {} \;
done

# Gpackets headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\(GC[A-Z][a-zA-Z]*\.h\)"|#include "../../Gpackets/GS/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\(GS[A-Z][a-zA-Z]*\.h\)"|#include "../../Gpackets/\1"|g' {} \;

# Cpackets headers (same directory)
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./Cpackets/\([^"]*\)"|#include "../\1"|g' {} \;

echo "Done!"

