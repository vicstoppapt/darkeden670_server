#!/bin/bash
# Fix CG*.h includes that were incorrectly changed

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

cd "$CPACKETS_GS_DIR" || exit 1

# Fix CG*.h includes - they should be in Cpackets, not gameserver
find . -name "*.cpp" -type f -exec sed -i 's|#include "../../../server/gameserver/CG\([A-Z][a-zA-Z]*\.h\)"|#include "../CG\1"|g' {} \;

echo "Fixed CG*.h includes!"

