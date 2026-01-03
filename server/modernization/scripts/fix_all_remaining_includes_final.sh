#!/bin/bash
# Fix ALL remaining missing includes in Cpackets/GS

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing all remaining missing includes..."

cd "$CPACKETS_GS_DIR" || exit 1

# Fix LoginServerManager.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../LoginServerManager.h"|#include "../../../server/gameserver/LoginServerManager.h"|g' {} \;

# Fix EffectGivePoint.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../EffectGivePoint.h"|#include "../../../server/gameserver/EffectGivePoint.h"|g' {} \;

# Fix EffectPremiumService.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../EffectPremiumService.h"|#include "../../../server/gameserver/EffectPremiumService.h"|g' {} \;

# Fix Utility.h (should be in Core, not Gpackets/GS)
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../Gpackets/GS/Utility.h"|#include "../../Utility.h"|g' {} \;

echo "Done!"
