#!/bin/bash
# Comprehensive script to fix ALL errors AND warnings in Cpackets/GS

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"
BASE_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core"

echo "=========================================="
echo "Fixing ALL errors AND warnings in Cpackets/GS"
echo "=========================================="

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory"; exit 1; }

# First, capture all errors to a file
echo "Capturing all errors..."
make -j16 2>&1 > /tmp/cpackets_gs_all_errors.txt

# Fix missing includes - PCFinder.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./PCFinder\.h"|#include "../../../server/gameserver/PCFinder.h"|g' {} \;

# Fix missing includes - CastleInfoManager.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./CastleInfoManager\.h"|#include "../../../server/gameserver/CastleInfoManager.h"|g' {} \;

# Fix missing includes - Shape.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./Shape\.h"|#include "../../Shape.h"|g' {} \;

# Fix missing includes - GCGetOffMotorCycle.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCGetOffMotorCycle\.h"|#include "../../Gpackets/GS/GCGetOffMotorCycle.h"|g' {} \;

# Copy any missing header files from base to GS
HEADERS=("GCDeleteInventoryItem.h" "GCLearnSkillFailed.h" "GCAddEffect.h" "GCMoveError.h" "GCTradeVerify.h" "GCCreateItem.h" "GCNoticeEvent.h" "GCSystemMessage.h" "GCCannotAdd.h" "GCDeleteObject.h" "GCRemoveEffect.h" "GCAddNewItemToZone.h" "GCDeleteandPickUpOK.h" "GCCannotUse.h")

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

echo "Done fixing includes and copying headers!"

