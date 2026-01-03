#!/bin/bash
# Fix ALL remaining missing includes

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"
BASE_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core"

echo "=========================================="
echo "Fixing ALL remaining missing includes"
echo "=========================================="

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory"; exit 1; }

# Fix Guild.h - should point to gameserver
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./Guild\.h"|#include "../../../server/gameserver/Guild.h"|g' {} \;

# Fix GCRemoveCorpseHead.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCRemoveCorpseHead\.h"|#include "../../Gpackets/GS/GCRemoveCorpseHead.h"|g' {} \;

# Fix GCGetOffMotorCycleFailed.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCGetOffMotorCycleFailed\.h"|#include "../../Gpackets/GS/GCGetOffMotorCycleFailed.h"|g' {} \;

# Fix GCRideMotorCycleOK.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCRideMotorCycleOK\.h"|#include "../../Gpackets/GS/GCRideMotorCycleOK.h"|g' {} \;

# Fix GCRideMotorCycleFailed.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCRideMotorCycleFailed\.h"|#include "../../Gpackets/GS/GCRideMotorCycleFailed.h"|g' {} \;

# Fix GCThrowBombOK2.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCThrowBombOK2\.h"|#include "../../Gpackets/GS/GCThrowBombOK2.h"|g' {} \;

# Fix GCThrowItemOK2.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCThrowItemOK2\.h"|#include "../../Gpackets/GS/GCThrowItemOK2.h"|g' {} \;

# Fix GCUnburrowFail.h
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCUnburrowFail\.h"|#include "../../Gpackets/GS/GCUnburrowFail.h"|g' {} \;

# Copy missing headers
HEADERS=("GCRemoveCorpseHead.h" "GCGetOffMotorCycleFailed.h" "GCRideMotorCycleOK.h" "GCRideMotorCycleFailed.h" "GCThrowBombOK2.h" "GCThrowItemOK2.h" "GCUnburrowFail.h")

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

echo "Done fixing all missing includes!"

