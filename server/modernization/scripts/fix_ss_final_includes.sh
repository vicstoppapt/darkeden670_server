#!/bin/bash
# Fix final include paths in SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing final include paths in SS directories..."

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    cd "$CORE_DIR/Gpackets/SS"
    # Fix Properties.h
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../Properties.h"|#include "../../Properties.h"|g' {} \;
    # Fix GameServerManager.h
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../GameServerManager.h"|#include "../../../server/sharedserver/GameServerManager.h"|g' {} \;
    # Fix DB.h
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../DB.h"|#include "../../../server/database/DB.h"|g' {} \;
    # Fix StringPool.h
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../StringPool.h"|#include "../../../server/sharedserver/StringPool.h"|g' {} \;
    echo "Fixed Gpackets/SS includes"
fi

echo "Done fixing final include paths."

