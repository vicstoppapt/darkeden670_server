#!/bin/bash
# Fix the final 18 compilation errors in Cpackets/GS

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"
BASE_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core"

echo "=========================================="
echo "Fixing final 18 compilation errors"
echo "=========================================="

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory"; exit 1; }

# Fix EventSave.h - should point to gameserver
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./EventSave\.h"|#include "../../../server/gameserver/EventSave.h"|g' {} \;

# Fix NicknameBook.h - should point to gameserver
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./NicknameBook\.h"|#include "../../../server/gameserver/NicknameBook.h"|g' {} \;

# Fix GCStatusCurrentHP.h - should point to Gpackets/GS
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCStatusCurrentHP\.h"|#include "../../Gpackets/GS/GCStatusCurrentHP.h"|g' {} \;

# Fix GCUseBonusPointOK.h - should point to Gpackets/GS
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCUseBonusPointOK\.h"|#include "../../Gpackets/GS/GCUseBonusPointOK.h"|g' {} \;

# Copy missing headers to GS
HEADERS=("GCStatusCurrentHP.h" "GCUseBonusPointOK.h")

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

# Fix GCAddNewItemToZone.h - need to fix include path for GCAddItemToZone.h
if [ -f "$BASE_DIR/Gpackets/GS/GCAddNewItemToZone.h" ]; then
    echo "Fixing GCAddNewItemToZone.h include path..."
    sed -i 's|#include "GCAddItemToZone\.h"|#include "../GCAddItemToZone.h"|g' "$BASE_DIR/Gpackets/GS/GCAddNewItemToZone.h"
fi

echo "Done fixing all errors!"

