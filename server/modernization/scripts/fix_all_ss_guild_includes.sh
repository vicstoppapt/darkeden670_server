#!/bin/bash
# Fix all Guild-related include paths in SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing all Guild-related include paths in SS directories..."

# Fix Cpackets/SS
if [ -d "$CORE_DIR/Cpackets/SS" ]; then
    cd "$CORE_DIR/Cpackets/SS"
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../GuildInfo.h"|#include "../../../server/sharedserver/GuildInfo.h"|g' {} \;
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../GuildManager.h"|#include "../../../server/sharedserver/GuildManager.h"|g' {} \;
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../Guild.h"|#include "../../../server/sharedserver/Guild.h"|g' {} \;
    echo "Fixed Cpackets/SS Guild includes"
fi

echo "Done fixing Guild-related include paths."

