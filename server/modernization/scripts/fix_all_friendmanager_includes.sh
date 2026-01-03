#!/bin/bash
# Fix all FriendManager.h include paths in SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing all FriendManager.h include paths in SS directories..."

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    cd "$CORE_DIR/Gpackets/SS"
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../FriendManager.h"|#include "../../../server/sharedserver/FriendManager.h"|g' {} \;
    echo "Fixed Gpackets/SS FriendManager.h includes"
fi

echo "Done fixing FriendManager.h include paths."

