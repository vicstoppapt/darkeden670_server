#!/bin/bash
# Fix Cpacket .cpp files to include headers from correct location

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

cd "$CPACKETS_GS_DIR" || exit 1

# Fix CG*.cpp files to include their headers from ../ not gameserver
for f in CG*.cpp; do
    if [ -f "$f" ]; then
        # Replace gameserver/CG*.h with ../CG*.h
        sed -i 's|#include "../../../server/gameserver/\(CG[A-Z][a-zA-Z]*\.h\)"|#include "../\1"|g' "$f"
    fi
done

echo "Done fixing Cpacket headers!"

