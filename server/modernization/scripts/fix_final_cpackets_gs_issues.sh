#!/bin/bash
# Final comprehensive fix for all remaining Cpackets/GS issues

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "=========================================="
echo "Final comprehensive fix for Cpackets/GS"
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

echo "Done fixing include paths!"

