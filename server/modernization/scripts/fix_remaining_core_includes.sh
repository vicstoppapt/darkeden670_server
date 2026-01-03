#!/bin/bash
# Fix remaining Core includes

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

cd "$CPACKETS_GS_DIR" || exit 1

# Fix SocketEncryptOutputStream.h - should be in Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' {} \;

# Fix StringStream.h - should be in Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/StringStream.h"|#include "../../StringStream.h"|g' {} \;

# Fix Properties.h - should be in Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/Properties.h"|#include "../../Properties.h"|g' {} \;

echo "Fixed remaining Core includes!"

