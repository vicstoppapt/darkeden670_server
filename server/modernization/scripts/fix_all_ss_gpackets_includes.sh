#!/bin/bash
# Fix all Gpackets include paths in SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing all Gpackets include paths in SS directories..."

# Fix Cpackets/SS
if [ -d "$CORE_DIR/Cpackets/SS" ]; then
    cd "$CORE_DIR/Cpackets/SS"
    find . -name "*.cpp" -type f -exec sed -i 's|#include "../Gpackets/|#include "../../Gpackets/|g' {} \;
    echo "Fixed Cpackets/SS Gpackets includes"
fi

echo "Done fixing Gpackets include paths."

