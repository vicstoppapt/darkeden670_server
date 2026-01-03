#!/bin/bash
# Comprehensive fix for ALL Core headers incorrectly pointing to gameserver
# This fixes headers that are actually in Core/, not gameserver/

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

cd "$CPACKETS_GS_DIR" || exit 1

echo "=========================================="
echo "Fixing ALL Core headers incorrectly pointing to gameserver..."
echo "This will fix ~300+ incorrect includes in one go!"
echo "=========================================="
echo ""

# Core headers that are DEFINITELY in Core/ (confirmed from directory listing)
CORE_HEADERS=(
    "Assert.h"
    "PetInfo.h"
    "NPCInfo.h"
    "SocketEncryptInputStream.h"
    "SocketEncryptOutputStream.h"
    "Encrypter.h"
    "Properties.h"
    "VSDateTime.h"
    "Shape.h"
    "Geometry.h"
    "GameTime.h"
    "Utility.h"
    "Types.h"
    "Exception.h"
    "Player.h"
    "PCSlayerInfo.h"
    "PCSlayerInfo2.h"
    "PCSlayerInfo3.h"
    "PCVampireInfo.h"
    "PCVampireInfo2.h"
    "PCVampireInfo3.h"
    "PCOustersInfo.h"
    "PCOustersInfo2.h"
    "PCOustersInfo3.h"
    "GuildInfo.h"
    "GuildInfo2.h"
    "GuildMemberInfo.h"
    "GuildMemberInfo2.h"
    "ServerGroupInfo.h"
    "WorldInfo.h"
    "NicknameInfo.h"
    "QuestStatusInfo.h"
    "StoreInfo.h"
    "ItemNameInfo.h"
    "InventoryInfo.h"
    "InventorySlotInfo.h"
    "GearInfo.h"
    "GearSlotInfo.h"
    "ExtraInfo.h"
    "ExtraSlotInfo.h"
    "PCItemInfo.h"
    "SubItemInfo.h"
    "ModifyInfo.h"
    "ModifyItemInfo.h"
    "EffectInfo.h"
    "SlayerSkillInfo.h"
    "VampireSkillInfo.h"
    "OustersSkillInfo.h"
    "SubSlayerSkillInfo.h"
    "SubVampireSkillInfo.h"
    "SubOustersSkillInfo.h"
    "WarInfo.h"
    "RaceWarInfo.h"
    "GuildWarInfo.h"
    "LevelWarInfo.h"
    "BloodBibleBonusInfo.h"
    "BloodBibleSignInfo.h"
    "SweeperBonusInfo.h"
    "RideMotorcycleInfo.h"
    "RideMotorcycleSlotInfo.h"
    "TimeChecker.h"
    "Packet.h"
    "PacketFactory.h"
    "PacketFactoryManager.h"
    "PacketIDSet.h"
    "PacketValidator.h"
    "Socket.h"
    "SocketAPI.h"
    "SocketImpl.h"
    "SocketInputStream.h"
    "SocketOutputStream.h"
    "StringStream.h"
    "Datagram.h"
    "DatagramPacket.h"
    "DatagramSocket.h"
    "SerialDatagram.h"
    "SerialDatagramPacket.h"
    "ServerSocket.h"
    "FileAPI.h"
    "Resource.h"
    "ResourceManager.h"
    "Update.h"
    "UpdateManager.h"
    "UpdateDef.h"
    "ScriptParameter.h"
    "SXml.h"
    "Singleton.h"
    "HashString.h"
    "ManualDebug.h"
    "EncryptUtility.h"
    "PlayerStatus.h"
    "PCInfo.h"
    "PCSkillInfo.h"
    "SlotInfo.h"
    "StringInfo.h"
    "InstanceDoungeonInfo.h"
    "Alignment.h"
    "AttributeListPacket.h"
    "FriendDetailInfo.h"
    "FriendGlobalOptionInfo.h"
    "FriendIndividualOptionInfo.h"
    "FriendSimpleInfo.h"
    "FriendWaitInfo.h"
)

echo "Fixing Core headers (../../Header.h)..."
FIXED_COUNT=0
for header in "${CORE_HEADERS[@]}"; do
    # Replace gameserver path with Core path (../../)
    COUNT=$(find . -name "*.cpp" -type f -exec grep -l "\.\./\.\./\.\./server/gameserver/${header}" {} \; | wc -l)
    if [ "$COUNT" -gt 0 ]; then
        find . -name "*.cpp" -type f -exec sed -i \
            "s|#include \"\.\./\.\./\.\./server/gameserver/${header}\"|#include \"../../${header}\"|g" {} \;
        echo "  Fixed ${header}: $COUNT files"
        FIXED_COUNT=$((FIXED_COUNT + COUNT))
    fi
    
    # Also fix if it's already using ../ (wrong relative path)
    COUNT2=$(find . -name "*.cpp" -type f -exec grep -l "#include \"\.\./${header}\"" {} \; | wc -l)
    if [ "$COUNT2" -gt 0 ]; then
        find . -name "*.cpp" -type f -exec sed -i \
            "s|#include \"\.\./${header}\"|#include \"../../${header}\"|g" {} \;
        echo "  Fixed ${header} (../ path): $COUNT2 files"
        FIXED_COUNT=$((FIXED_COUNT + COUNT2))
    fi
done

echo ""
echo "Fixing server/ headers (../../../server/Header.h)..."
# Special cases - headers that are in server/ not Core/
SERVER_HEADERS=("LogClient.h" "Timeval.h" "Thread.h")
for header in "${SERVER_HEADERS[@]}"; do
    COUNT=$(find . -name "*.cpp" -type f -exec grep -l "\.\./\.\./\.\./server/gameserver/${header}" {} \; | wc -l)
    if [ "$COUNT" -gt 0 ]; then
        find . -name "*.cpp" -type f -exec sed -i \
            "s|#include \"\.\./\.\./\.\./server/gameserver/${header}\"|#include \"../../../server/${header}\"|g" {} \;
        echo "  Fixed ${header}: $COUNT files"
        FIXED_COUNT=$((FIXED_COUNT + COUNT))
    fi
done

echo ""
echo "=========================================="
echo "Done! Fixed $FIXED_COUNT include statements"
echo "=========================================="
echo ""

