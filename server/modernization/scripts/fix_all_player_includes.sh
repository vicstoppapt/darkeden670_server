#!/bin/bash
# Script #19: Fix all Player.h include paths in handlers

cd dev-workstation/src/Core

echo "=== Fixing all Player.h include paths ==="

# Fix Cpackets handlers
cd Cpackets/LS
for f in *Handler.cpp; do
    if [ -f "$f" ]; then
        # Remove all wrong Player.h includes
        sed -i '/#include "\.\.\/\.\.\/\.\.\/server\/Player\.h"/d' "$f"
        # Add correct include if not present
        if ! grep -q "#include \"../../Player.h\"" "$f"; then
            # Add after first include
            sed -i '0,/^#include/a #include "../../Player.h"' "$f"
        fi
    fi
done
echo "Fixed Cpackets handlers"

# Fix Spackets handlers
cd ../../Spackets/LS
for f in *Handler.cpp; do
    if [ -f "$f" ]; then
        # Remove all wrong Player.h includes
        sed -i '/#include "\.\.\/\.\.\/\.\.\/server\/Player\.h"/d' "$f"
        # Add correct include if not present
        if ! grep -q "#include \"../../Player.h\"" "$f"; then
            # Add after first include
            sed -i '0,/^#include/a #include "../../Player.h"' "$f"
        fi
    fi
done
echo "Fixed Spackets handlers"

echo ""
echo "=== Done! ==="

