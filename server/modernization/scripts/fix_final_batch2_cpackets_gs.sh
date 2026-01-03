#!/bin/bash
# Script to fix final batch 2 of include paths in Cpackets/GS directory

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

echo "Fixing final batch 2 of include paths in Cpackets/GS directory..."

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory to $CPACKETS_GS_DIR"; exit 1; }

# Fix Gpackets headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./GCAddEffect\.h"|#include "../../Gpackets/GS/GCAddEffect.h"|g' {} \;

# Fix Core headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./PCFinder\.h"|#include "../../PCFinder.h"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./CastleInfoManager\.h"|#include "../../CastleInfoManager.h"|g' {} \;

echo "Done fixing final batch 2 of include paths!"

