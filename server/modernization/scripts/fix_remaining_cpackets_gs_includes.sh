#!/bin/bash
# Script to fix remaining include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing remaining include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix Core headers - should be ../../Header.h
CORE_HEADERS=(
    "PCSlayerInfo2.h" "PCVampireInfo2.h" "PCOustersInfo2.h"
    "PlayerCreature.h" "ZoneUtil.h" "ZoneGroup.h" "PCFinder.h"
    "GuildManager.h" "Guild.h" "TelephoneCenter.h" "EventSave.h"
    "EventRegeneration.h" "EventHeadCount.h" "NPCInfo.h"
    "Properties.h" "LogClient.h" "Thread.h" "ResurrectLocationManager.h"
    "SharedServerManager.h" "BillingPlayerManager.h" "Encrypter.h"
    "LogDef.h" "EventSystemMessage.h" "CastleInfoManager.h"
    "PKZoneInfoManager.h" "EventZoneInfo.h" "NicknameBook.h"
    "EffectGhost.h" "EffectDSG.h" "EffectGivePoint.h"
    "EffectPremiumService.h" "CreatureUtil.h" "GCDisconnect.h"
    "GCUpdateInfo.h" "GCSystemMessage.h" "GSGuildMemberLogOn.h"
    "GSLogin.h" "SystemAvailabilitiesManager.h" "GDRLairManager.h"
    "GameServerInfo.h" "GameServerInfoManager.h" "GCUpdateWeekItemList.h"
    "WeekItemListManager.h" "LoginServerManager.h" "WeatherManager.h"
    "DynamicZoneManager.h" "Viewable.h" "MenegrothDoungeonManager.h"
    "DB.h" "Assert.h"
)

for header in "${CORE_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"../${header}\"|#include \"../../${header}\"|g" {} \;
done

# Fix Gpackets headers - should be ../../Gpackets/GS/Header.h
GPACKETS_HEADERS=(
    "GCCreateItem.h" "GCSystemMessage.h" "GCGlobalChat.h"
)

for header in "${GPACKETS_HEADERS[@]}"; do
    find . -name "*.cpp" -type f -exec sed -i "s|#include \"../${header}\"|#include \"../../Gpackets/GS/${header}\"|g" {} \;
done

# Fix skill headers - should be ../../../server/gameserver/skill/Header.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./SkillHandlerManager\.h"|#include "../../../server/gameserver/skill/SkillHandlerManager.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\.\./\.\./\.\./server/gameserver/Skill\.h"|#include "../../../server/gameserver/skill/Skill.h"|g' {} \;

# Fix item headers - should be ../../../server/gameserver/item/Header.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\.\./\.\./\.\./server/gameserver/Relic\.h"|#include "../../../server/gameserver/item/Relic.h"|g' {} \;

# Fix mission headers - should be ../../../server/gameserver/mission/Header.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./mission/\([^"]*\)\.h"|#include "../../../server/gameserver/mission/\1.h"|g' {} \;

# Fix chinabilling headers - should be ../../../server/gameserver/chinabilling/Header.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./chinabilling/\([^"]*\)\.h"|#include "../../../server/gameserver/chinabilling/\1.h"|g' {} \;

# Fix types headers - should be ../../types/Header.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./types/\([^"]*\)\.h"|#include "../../types/\1.h"|g' {} \;

echo "Done fixing remaining include paths!"

