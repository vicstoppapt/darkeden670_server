#!/bin/bash
# Script to fix ALL include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing ALL include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix Assert.h - should be ../../Assert.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "../Assert.h"|#include "../../Assert.h"|g' {} \;

# Fix Gpackets includes - should be ../../Gpackets/GS/Header.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "../GCCannotAdd.h"|#include "../../Gpackets/GS/GCCannotAdd.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "../GCTradeVerify.h"|#include "../../Gpackets/GS/GCTradeVerify.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "../GCModifyInformation.h"|#include "../../Gpackets/GS/GCModifyInformation.h"|g' {} \;

# Fix gameserver includes - should be ../../../server/gameserver/Header.h
GAMESERVER_HEADERS=(
    "GamePlayer.h" "Zone.h" "Slayer.h" "Vampire.h" "Ousters.h"
    "Inventory.h" "Item.h" "ItemUtil.h" "ItemInfo.h" "ItemInfoManager.h"
    "ItemFactoryManager.h" "TradeManager.h" "PacketUtil.h" "VariableManager.h"
    "ContractOfBloodUtil.h" "InfoClassManager.h" "Monster.h"
    "IncomingPlayerManager.h" "ZoneGroupManager.h" "ZoneInfoManager.h"
    "ZonePlayerManager.h" "Skill.h" "Relic.h"
)

for header in "${GAMESERVER_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"../${header}\"|#include \"../../../server/gameserver/${header}\"|g" {} \;
done

# Fix item includes - should be ../../../server/gameserver/item/Header.h
ITEM_HEADERS=(
    "Belt.h" "OustersArmsband.h" "SubInventory.h"
)

for header in "${ITEM_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"../item/${header}\"|#include \"../../../server/gameserver/item/${header}\"|g" {} \;
done

# Fix skill includes - should be ../../../server/gameserver/skill/Header.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./skill/\([^"]*\)\.h"|#include "../../../server/gameserver/skill/\1.h"|g' {} \;

echo "Done fixing include paths!"

