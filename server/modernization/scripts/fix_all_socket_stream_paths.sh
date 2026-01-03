#!/bin/bash
# Script #31: Fix ALL Socket stream include paths in LS directories

cd dev-workstation/src/Core

echo "=== Fixing ALL Socket stream include paths ==="

# Fix all LS directories
for dir in Gpackets/LS Cpackets/LS Spackets/LS; do
    if [ -d "$dir" ]; then
        echo "Fixing $dir..."
        find "$dir" -name '*.cpp' -type f -exec sed -i 's|#include "../SocketInputStream.h"|#include "../../SocketInputStream.h"|g' {} \;
        find "$dir" -name '*.cpp' -type f -exec sed -i 's|#include "../SocketOutputStream.h"|#include "../../SocketOutputStream.h"|g' {} \;
        echo "  Fixed $dir"
    fi
done

echo ""
echo "=== Done! ==="

