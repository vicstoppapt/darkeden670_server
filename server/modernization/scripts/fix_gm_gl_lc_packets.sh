#!/bin/bash
# Script #20: Fix GM, GL, and LC packet implementations for login server

cd dev-workstation/src/Core

echo "=== Fixing GM, GL, and LC packet implementations ==="

# Fix Gpackets/LS - GM and GL packets
cd Gpackets/LS

# GMServerInfo - needs constructor
if [ -f "../GMServerInfo.cpp" ]; then
    cp "../GMServerInfo.cpp" "GMServerInfo.cpp"
    sed -i 's|^#include "GM|#include "../GM|g' "GMServerInfo.cpp"
    echo "  Fixed: GMServerInfo"
fi

# GL packets - need full implementations
for f in GLIncomingConnection GLIncomingConnectionError GLIncomingConnectionOK GLKickVerify; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GL|#include "../GL|g' "${f}.cpp"
        sed -i 's|^#include "Datagram|#include "../Datagram|g' "${f}.cpp"
        echo "  Fixed: $f"
    fi
done

# Fix Lpackets/LS - LC and LG packets
cd ../../Lpackets/LS

# LC packets - need full implementations
for f in LCCreatePCError LCCreatePCOK LCDeletePCError LCDeletePCOK LCPCList LCQueryResultPlayerID LCQueryResultCharacterName LCReconnect LCRegisterPlayerError LCRegisterPlayerOK LCSelectPCError LCVersionCheckOK; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "LC|#include "../LC|g' "${f}.cpp"
        sed -i 's|^#include "LG|#include "../LG|g' "${f}.cpp"
        echo "  Fixed: $f"
    fi
done

# LG packets
for f in LGIncomingConnection LGIncomingConnectionOK LGIncomingConnectionError; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "LG|#include "../LG|g' "${f}.cpp"
        sed -i 's|^#include "Datagram|#include "../Datagram|g' "${f}.cpp"
        echo "  Fixed: $f"
    fi
done

echo ""
echo "=== Done! ==="

