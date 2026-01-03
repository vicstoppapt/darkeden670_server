#!/bin/bash
# Fix remaining CL* headers in GS directory

CPACKETS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets"
CPACKETS_GS_DIR="$CPACKETS_DIR/GS"

cd "$CPACKETS_DIR" || exit 1

echo "Copying CL* headers from base to GS..."
for file in CLCreatePC CLDeletePC CLGetPCList CLLogin; do
    if [ -f "${file}.h" ]; then
        cp "${file}.h" "GS/${file}.h" 2>&1 && echo "  Copied ${file}.h"
    fi
done

cd "$CPACKETS_GS_DIR" || exit 1

echo ""
echo "Fixing CL* header include paths..."
for file in CLCreatePC CLDeletePC CLGetPCList CLLogin; do
    if [ -f "${file}.h" ]; then
        sed -i 's|#include "Packet\.h"|#include "../../Packet.h"|g' "${file}.h"
        sed -i 's|#include "PacketFactory\.h"|#include "../../PacketFactory.h"|g' "${file}.h"
        echo "  Fixed ${file}.h"
    fi
done

echo ""
echo "Done!"

