#!/bin/bash
# Script #30: Fix slist references in LS .cpp files

cd dev-workstation/src/Core

echo "=== Fixing slist references in LS .cpp files ==="

# Fix all LS directories
for dir in Gpackets/LS Cpackets/LS Spackets/LS; do
    if [ -d "$dir" ]; then
        echo "Fixing $dir..."
        # Replace slist with list
        find "$dir" -name '*.cpp' -type f -exec sed -i 's/slist</list</g' {} \;
        find "$dir" -name '*.cpp' -type f -exec sed -i 's/slist>/list>/g' {} \;
        echo "  Fixed $dir"
    fi
done

echo ""
echo "=== Done! ==="

