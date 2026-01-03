#!/bin/bash
# Final comprehensive fix for ALL remaining Cpackets/GS issues

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"
BASE_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core"

echo "=========================================="
echo "Final comprehensive fix for ALL remaining issues"
echo "=========================================="

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory"; exit 1; }

# Fix PCFinder.h - should point to gameserver
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./PCFinder\.h"|#include "../../../server/gameserver/PCFinder.h"|g' {} \;

# Fix CastleInfoManager.h - should point to gameserver  
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./CastleInfoManager\.h"|#include "../../../server/gameserver/CastleInfoManager.h"|g' {} \;

# Fix Shape.h - should point to Core
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./Shape\.h"|#include "../../Shape.h"|g' {} \;

# Fix GCGetOffMotorCycle.h - should point to Gpackets/GS
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCGetOffMotorCycle\.h"|#include "../../Gpackets/GS/GCGetOffMotorCycle.h"|g' {} \;

# Add missing includes for GCMoveError
find . -name "CGMoveHandler.cpp" -type f -exec sed -i '/#include "\.\.\/\.\.\/Gpackets\/GS\/GCMoveError\.h"/a\	#include "../../Gpackets/GS/GCMoveError.h"' {} \;

# Copy missing headers to GS if they don't exist or are empty
HEADERS=("GCDeleteInventoryItem.h" "GCLearnSkillFailed.h" "GCAddEffect.h" "GCMoveError.h")

for header in "${HEADERS[@]}"; do
    GS_HEADER="$BASE_DIR/Gpackets/GS/$header"
    BASE_HEADER="$BASE_DIR/Gpackets/$header"
    
    if [ ! -f "$GS_HEADER" ] || [ ! -s "$GS_HEADER" ]; then
        if [ -f "$BASE_HEADER" ] && [ -s "$BASE_HEADER" ]; then
            echo "Copying $header to GS..."
            cp "$BASE_HEADER" "$GS_HEADER"
        fi
    fi
done

echo "Done fixing all issues!"

