#!/bin/bash
# Fix final missing includes

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

cd "$CPACKETS_GS_DIR" || exit 1

# Fix CL*.h - should be in Cpackets
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/CL\([A-Z][a-zA-Z]*\.h\)"|#include "../CL\1"|g' {} \;

# Fix SocketEncryptInputStream.h - should be in Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' {} \;

# Fix Timeval.h - should be in Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/Timeval.h"|#include "../../Timeval.h"|g' {} \;

# Fix LogClient.h - should be in Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/LogClient.h"|#include "../../LogClient.h"|g' {} \;

# Fix NPCInfo.h - should be in Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/NPCInfo.h"|#include "../../NPCInfo.h"|g' {} \;

# Fix PetInfo.h - should be in Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/PetInfo.h"|#include "../../PetInfo.h"|g' {} \;

echo "Fixed final missing includes!"

