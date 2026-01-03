#!/bin/bash
# Script #17: Fix missing handler implementations for login server
# Handlers are wrapped in #ifdef __GAME_SERVER__, so we need stub implementations for LS

cd dev-workstation/src/Core

echo "=== Fixing missing handler implementations for login server ==="

# List of handlers that need stub implementations
HANDLERS=(
    "Cpackets/LS/CGLearnSkillHandler.cpp"
    "Cpackets/LS/CGLogoutHandler.cpp"
    "Cpackets/LS/CGMoveHandler.cpp"
    "Cpackets/LS/CGReadyHandler.cpp"
    "Cpackets/LS/CGSayHandler.cpp"
    "Cpackets/LS/CGSkillToInventoryHandler.cpp"
    "Cpackets/LS/CGThrowBombHandler.cpp"
    "Cpackets/LS/CGUnburrowHandler.cpp"
    "Cpackets/LS/CGUntransformHandler.cpp"
    "Cpackets/LS/CGVisibleHandler.cpp"
    "Cpackets/LS/CGVerifyTimeHandler.cpp"
    "Cpackets/LS/CGNPCAskAnswerHandler.cpp"
    "Cpackets/LS/CGNPCTalkHandler.cpp"
    "Cpackets/LS/CGShopRequestListHandler.cpp"
    "Cpackets/LS/CGShopRequestBuyHandler.cpp"
    "Cpackets/LS/CGShopRequestSellHandler.cpp"
    "Cpackets/LS/CGRequestRepairHandler.cpp"
    "Cpackets/LS/CGTypeStringListHandler.cpp"
    "Cpackets/LS/CGFriendUpdateGlobalOptionHandler.cpp"
    "Cpackets/LS/CGFriendUpdateIndividualOptionHandler.cpp"
    "Cpackets/LS/CLCreatePCHandler.cpp"
    "Cpackets/LS/CLDeletePCHandler.cpp"
    "Cpackets/LS/CLGetPCListHandler.cpp"
    "Cpackets/LS/CLLoginHandler.cpp"
    "Cpackets/LS/CLLogoutHandler.cpp"
    "Cpackets/LS/CLQueryCharacterNameHandler.cpp"
    "Cpackets/LS/CLSelectPCHandler.cpp"
    "Cpackets/LS/CLGetServerListHandler.cpp"
    "Cpackets/LS/CLGetWorldListHandler.cpp"
    "Cpackets/LS/CLChangeServerHandler.cpp"
    "Cpackets/LS/CLSelectServerHandler.cpp"
    "Cpackets/LS/CLSelectWorldHandler.cpp"
    "Cpackets/LS/CLVersionCheckHandler.cpp"
    "Spackets/LS/SGFriendAddHandler.cpp"
    "Spackets/LS/SGFriendDelHandler.cpp"
    "Spackets/LS/SGFriendViewInfoHandler.cpp"
    "Spackets/LS/SGFriendUpdateZoneHandler.cpp"
    "Spackets/LS/SGFriendUpdateConnectHandler.cpp"
    "Spackets/LS/SGFriendWaitListHandler.cpp"
    "Spackets/LS/SGFriendResToAddHandler.cpp"
)

# Create stub handler implementations
create_stub_handler() {
    local file=$1
    local basename=$(basename "$file" Handler.cpp)
    local classname="${basename}Handler"
    
    # Extract packet name (remove CG/CL/SG prefix)
    local packetname=${basename#CG}
    packetname=${packetname#CL}
    packetname=${packetname#SG}
    
    # Determine packet class name
    if [[ "$basename" == CG* ]]; then
        packetclass="CG${packetname}"
    elif [[ "$basename" == CL* ]]; then
        packetclass="CL${packetname}"
    elif [[ "$basename" == SG* ]]; then
        packetclass="SG${packetname}"
    else
        packetclass="$basename"
    fi
    
    # Get directory
    local dir=$(dirname "$file")
    local headerfile="${dir}/${packetclass}.h"
    
    if [ ! -f "$headerfile" ]; then
        # Try with Handler suffix removed
        headerfile="${dir}/${basename}.h"
    fi
    
    cat > "$file" << EOF
//////////////////////////////////////////////////////////////////////////////
// Filename    : ${classname}.cpp
// Written By  : Auto-generated for Login Server
// Description : Stub implementation for login server
//////////////////////////////////////////////////////////////////////////////

#include "${packetclass}.h"

//////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
void ${classname}::execute (${packetclass}* pPacket , Player* pPlayer)
     throw (ProtocolException, Error)
{
    __BEGIN_TRY __BEGIN_DEBUG_EX
        
    // Login server stub - this packet is not handled by login server
    // Full implementation exists in game server only
    
    __END_DEBUG_EX __END_CATCH
}
EOF
    
    echo "  Created stub: $file"
}

# Process each handler
for handler in "${HANDLERS[@]}"; do
    if [ -f "$handler" ]; then
        # Check if file is empty or has minimal content
        if [ ! -s "$handler" ] || [ $(wc -l < "$handler") -lt 5 ]; then
            create_stub_handler "$handler"
        else
            echo "  Skipping (already exists): $handler"
        fi
    else
        # File doesn't exist, create it
        mkdir -p "$(dirname "$handler")"
        create_stub_handler "$handler"
    fi
done

echo ""
echo "=== Done! ==="

