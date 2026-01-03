#!/bin/bash
# Comprehensive fix for all remaining missing includes

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

cd "$CPACKETS_GS_DIR" || exit 1

# Fix all common patterns systematically
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\([A-Z][a-zA-Z]*\.h\)"|#include "../../../server/gameserver/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./\([A-Z][a-zA-Z]*\.h\)"|#include "../../../server/gameserver/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./item/\([^"]*\)"|#include "../../../server/gameserver/item/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./skill/\([^"]*\)"|#include "../../../server/gameserver/skill/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./war/\([^"]*\)"|#include "../../../server/gameserver/war/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./mission/\([^"]*\)"|#include "../../../server/gameserver/mission/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./ctf/\([^"]*\)"|#include "../../../server/gameserver/ctf/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./billing/\([^"]*\)"|#include "../../../server/gameserver/billing/\1"|g' {} \;

# Fix Gpackets includes
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./\(GC[A-Z][a-zA-Z]*\.h\)"|#include "../../Gpackets/\1"|g' {} \;
find . -name "*.cpp" -type f -exec sed -i 's|#include "\.\./\.\./\(GS[A-Z][a-zA-Z]*\.h\)"|#include "../../Gpackets/\1"|g' {} \;

echo "Done fixing includes!"
