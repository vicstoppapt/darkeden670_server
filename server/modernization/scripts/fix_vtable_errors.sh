#!/bin/bash
# Script to fix vtable errors by copying full implementations and fixing includes

set -e

echo "=== Fixing vtable errors ==="

# Fix CGTypeStringList
if [ -f "dev-workstation/src/Core/Cpackets/CGTypeStringList.cpp" ]; then
    echo "Copying CGTypeStringList.cpp"
    cp "dev-workstation/src/Core/Cpackets/CGTypeStringList.cpp" "dev-workstation/src/Core/Cpackets/LS/CGTypeStringList.cpp"
    # Fix include path
    sed -i 's|^#include "CGTypeStringList.h"|#include "../CGTypeStringList.h"|' "dev-workstation/src/Core/Cpackets/LS/CGTypeStringList.cpp"
fi

# Fix CGFriendUpdateGlobalOption
if [ -f "dev-workstation/src/Core/Cpackets/CGFriendUpdateGlobalOption.cpp" ]; then
    echo "Copying CGFriendUpdateGlobalOption.cpp"
    cp "dev-workstation/src/Core/Cpackets/CGFriendUpdateGlobalOption.cpp" "dev-workstation/src/Core/Cpackets/LS/CGFriendUpdateGlobalOption.cpp"
fi

# Fix CGFriendUpdateIndividualOption
if [ -f "dev-workstation/src/Core/Cpackets/CGFriendUpdateIndividualOption.cpp" ]; then
    echo "Copying CGFriendUpdateIndividualOption.cpp"
    cp "dev-workstation/src/Core/Cpackets/CGFriendUpdateIndividualOption.cpp" "dev-workstation/src/Core/Cpackets/LS/CGFriendUpdateIndividualOption.cpp"
fi

# Fix SGFriend packets
for friend_packet in SGFriendAdd SGFriendDel SGFriendViewInfo SGFriendUpdateZone SGFriendUpdateConnect SGFriendWaitList SGFriendResToAdd; do
    if [ -f "dev-workstation/src/Core/Spackets/${friend_packet}.cpp" ]; then
        echo "Copying ${friend_packet}.cpp"
        cp "dev-workstation/src/Core/Spackets/${friend_packet}.cpp" "dev-workstation/src/Core/Spackets/LS/${friend_packet}.cpp"
    fi
done

# Fix GC packets with vtable errors
for gc_packet in GCCannotAdd GCCannotUse GCCreatureDied GCChangeDarkLight GCChangeWeather GCDeleteInventoryItem GCDeleteObject GCDeleteandPickUpOK GCDisconnect GCFakeMove GCFastMove GCRemoveCorpseHead GCRemoveInjuriousCreature; do
    if [ -f "dev-workstation/src/Core/Gpackets/${gc_packet}.cpp" ]; then
        echo "Copying ${gc_packet}.cpp"
        cp "dev-workstation/src/Core/Gpackets/${gc_packet}.cpp" "dev-workstation/src/Core/Gpackets/LS/${gc_packet}.cpp"
    fi
done

echo ""
echo "=== Done ==="

