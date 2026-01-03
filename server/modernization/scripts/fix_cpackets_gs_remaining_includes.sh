#!/bin/bash
# Script to fix remaining include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing remaining include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix Gpackets includes - should point to ../GCCannotAdd.h (same directory level as GS)
# GCCannotAdd.h is in Core/Gpackets/GS/, so from Cpackets/GS/ it's ../GCCannotAdd.h
find . -name "*.cpp" -print0 | xargs -0 sed -i 's|#include "\.\./Gpackets/\([^"]*\)\.h"|#include "../\1.h"|g'

# Fix Core includes - should point to ../../ (SocketEncryptInputStream, StringStream, etc.)
CORE_HEADERS=(
    "SocketEncryptInputStream.h" "SocketEncryptOutputStream.h"
    "StringStream.h" "SocketInputStream.h" "SocketOutputStream.h"
)

for header in "${CORE_HEADERS[@]}"; do
    find . -name "*.cpp" -print0 | xargs -0 sed -i "s|#include \"\.\./${header}\"|#include \"../../${header}\"|g"
done

# Fix gameserver includes - should point to ../../../server/gameserver/
GAMESERVER_HEADERS=(
    "Relic.h" "Skill.h"
)

for header in "${GAMESERVER_HEADERS[@]}"; do
    find . -name "*.cpp" -print0 | xargs -0 sed -i "s|#include \"\.\./${header}\"|#include \"../../../server/gameserver/${header}\"|g"
done

# Fix skill includes - should point to ../../../server/gameserver/skill/
find . -name "*.cpp" -print0 | xargs -0 sed -i 's|#include "\.\./skill/\([^"]*\)\.h"|#include "../../../server/gameserver/skill/\1.h"|g'

echo "Done fixing remaining include paths!"

