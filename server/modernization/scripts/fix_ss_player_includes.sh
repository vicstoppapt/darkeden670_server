#!/bin/bash
# Fix Player.h include paths in SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing Player.h include paths in SS directories..."

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    find "$CORE_DIR/Gpackets/SS" -name "*.cpp" -type f -exec sed -i 's|#include "../Player.h"|#include "../../Player.h"|g' {} \;
    echo "Fixed Gpackets/SS Player.h includes"
fi

# Fix Cpackets/SS
if [ -d "$CORE_DIR/Cpackets/SS" ]; then
    find "$CORE_DIR/Cpackets/SS" -name "*.cpp" -type f -exec sed -i 's|#include "../Player.h"|#include "../../Player.h"|g' {} \;
    echo "Fixed Cpackets/SS Player.h includes"
fi

# Fix Spackets/SS
if [ -d "$CORE_DIR/Spackets/SS" ]; then
    find "$CORE_DIR/Spackets/SS" -name "*.cpp" -type f -exec sed -i 's|#include "../Player.h"|#include "../../Player.h"|g' {} \;
    echo "Fixed Spackets/SS Player.h includes"
fi

echo "Done fixing Player.h include paths."

