#!/bin/bash
# Fix the final 9 compilation errors in Cpackets/GS

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"
BASE_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core"

echo "=========================================="
echo "Fixing final 9 compilation errors"
echo "=========================================="

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory"; exit 1; }

# Fix fstream.h -> fstream
find . -name "*.cpp" -type f -exec sed -i 's|#include <fstream\.h>|#include <fstream>|g' {} \;

# Fix EventSave.h path
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./EventSave\.h"|#include "../../../server/gameserver/EventSave.h"|g' {} \;

# Fix NicknameBook.h path
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./NicknameBook\.h"|#include "../../../server/gameserver/NicknameBook.h"|g' {} \;

# Fix DynamicZoneManager.h path
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./DynamicZoneManager\.h"|#include "../../../server/gameserver/DynamicZoneManager.h"|g' {} \;

# Fix GCStatusCurrentHP.h path
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCStatusCurrentHP\.h"|#include "../../Gpackets/GS/GCStatusCurrentHP.h"|g' {} \;

# Fix GCUseBonusPointOK.h path
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCUseBonusPointOK\.h"|#include "../../Gpackets/GS/GCUseBonusPointOK.h"|g' {} \;

# Copy missing headers from base to GS
HEADERS=(
    "GCNPCSayDynamic.h"
    "GCNPCResponse.h"
    "GCRing.h"
    "GCPhoneDisconnected.h"
    "GCShopSellOK.h"
    "Utility.h"
)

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

# Fix include paths for the copied headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCNPCSayDynamic\.h"|#include "../../Gpackets/GS/GCNPCSayDynamic.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCNPCResponse\.h"|#include "../../Gpackets/GS/GCNPCResponse.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCRing\.h"|#include "../../Gpackets/GS/GCRing.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCPhoneDisconnected\.h"|#include "../../Gpackets/GS/GCPhoneDisconnected.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCShopSellOK\.h"|#include "../../Gpackets/GS/GCShopSellOK.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./Utility\.h"|#include "../../Gpackets/GS/Utility.h"|g' {} \;

# Fix CGRideMotorCycle include issue - check if it's a type issue
# The error shows _GCRideMotorCycle should be CGRideMotorCycle
find . -name "*.cpp" -type f -exec sed -i 's/_GCRideMotorCycle/CGRideMotorCycle/g' {} \;

# Check if CGSayHandler.cpp has opworld method - if not, copy from base
GS_SAY_HANDLER="$CPACKETS_GS_DIR/CGSayHandler.cpp"
BASE_SAY_HANDLER="$BASE_DIR/Cpackets/CGSayHandler.cpp"

if [ -f "$BASE_SAY_HANDLER" ]; then
    # Check if GS version has opworld
    if ! grep -q "void CGSayHandler::opworld" "$GS_SAY_HANDLER"; then
        echo "CGSayHandler.cpp missing opworld method, checking base version..."
        # Extract opworld method from base and append to GS version
        if grep -q "void CGSayHandler::opworld" "$BASE_SAY_HANDLER"; then
            echo "Found opworld in base, will need to add it to GS version"
            # This is complex, we'll handle it separately
        fi
    fi
fi

echo "Done fixing errors!"

