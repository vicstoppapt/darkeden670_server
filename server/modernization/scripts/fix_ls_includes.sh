#!/bin/bash
# Script to fix include paths in LS directory files

set -e

echo "=== Fixing include paths in LS directories ==="

# Fix Cpackets/LS includes
find "dev-workstation/src/Core/Cpackets/LS" -name "*.cpp" -type f | while read file; do
    # Fix includes that don't have ../
    sed -i 's|^#include "\([A-Z]|#include "../\1|' "$file"
    # Fix includes that have wrong path
    sed -i 's|^#include "\(CG\|CL\|SG\)|#include "../\1|' "$file"
done

# Fix Gpackets/LS includes
find "dev-workstation/src/Core/Gpackets/LS" -name "*.cpp" -type f | while read file; do
    # Fix includes that don't have ../
    sed -i 's|^#include "\([A-Z]|#include "../\1|' "$file"
    # Fix includes that have wrong path
    sed -i 's|^#include "\(GC\|LG\)|#include "../\1|' "$file"
done

# Fix Spackets/LS includes
find "dev-workstation/src/Core/Spackets/LS" -name "*.cpp" -type f | while read file; do
    # Fix includes that don't have ../
    sed -i 's|^#include "\([A-Z]|#include "../\1|' "$file"
    # Fix includes that have wrong path
    sed -i 's|^#include "\(SG\|LS\)|#include "../\1|' "$file"
done

echo "=== Done ==="

