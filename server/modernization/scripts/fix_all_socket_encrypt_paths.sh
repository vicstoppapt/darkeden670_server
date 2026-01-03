#!/bin/bash
# Script #29: Fix ALL SocketEncrypt include paths in LS directories

cd dev-workstation/src/Core

echo "=== Fixing ALL SocketEncrypt include paths ==="

# Fix all LS directories
for dir in Gpackets/LS Cpackets/LS Spackets/LS; do
    if [ -d "$dir" ]; then
        echo "Fixing $dir..."
        find "$dir" -name '*.cpp' -type f -exec sed -i 's|#include "../SocketEncrypt|#include "../../SocketEncrypt|g' {} \;
        find "$dir" -name '*.cpp' -type f -exec sed -i 's|#include "Assert|#include "../../Assert|g' {} \;
        echo "  Fixed $dir"
    fi
done

echo ""
echo "=== Done! ==="

