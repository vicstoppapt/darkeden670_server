#!/bin/bash
# Fix all Spackets include paths in SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing all Spackets include paths in SS directories..."

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    cd "$CORE_DIR/Gpackets/SS"
    # Fix all ../Spackets/ to ../../Spackets/
    for file in *.cpp; do
        if [ -f "$file" ]; then
            sed -i 's|#include "../Spackets/|#include "../../Spackets/|g' "$file"
        fi
    done
    echo "Fixed Gpackets/SS Spackets includes"
fi

echo "Done fixing Spackets include paths."

