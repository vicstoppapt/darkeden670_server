#!/bin/bash
# Fix all Properties.h include paths in SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing all Properties.h include paths in SS directories..."

# Fix Cpackets/SS
if [ -d "$CORE_DIR/Cpackets/SS" ]; then
    cd "$CORE_DIR/Cpackets/SS"
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../Properties.h"|#include "../../Properties.h"|g' {} \;
    echo "Fixed Cpackets/SS Properties.h includes"
fi

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    cd "$CORE_DIR/Gpackets/SS"
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../Properties.h"|#include "../../Properties.h"|g' {} \;
    echo "Fixed Gpackets/SS Properties.h includes"
fi

echo "Done fixing Properties.h include paths."

