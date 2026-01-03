#!/bin/bash
# Fix ALL missing includes in Cpackets/GS

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"
BASE_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core"

echo "=========================================="
echo "Fixing ALL missing includes"
echo "=========================================="

cd "$CPACKETS_GS_DIR" || { echo "Failed to change directory"; exit 1; }

# Common patterns - fix systematically
# Gameserver headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./\([A-Z][a-zA-Z]*\.h\)"|#include "../../../server/gameserver/\1"|g' {} \;

# Gpackets headers
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\(GC[A-Z][a-zA-Z]*\.h\)"|#include "../../Gpackets/GS/\1"|g' {} \;

# Core headers (if not already fixed)
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\([A-Z][a-zA-Z]*\.h\)"|#include "../../\1"|g' {} \;

echo "Done fixing includes!"

