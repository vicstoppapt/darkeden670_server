#!/bin/bash
# Script to fix all include paths in LS directories

BASE_DIR="dev-workstation/src/Core"

echo "=== Fixing include paths in LS directories ==="

# Fix Gpackets/LS - GC includes
find "${BASE_DIR}/Gpackets/LS" -name "*.cpp" -type f | while read file; do
    sed -i 's|^#include "GC|#include "../GC|g' "$file"
done

# Fix Cpackets/LS - CG and CL includes  
find "${BASE_DIR}/Cpackets/LS" -name "*.cpp" -type f | while read file; do
    sed -i 's|^#include "CG|#include "../CG|g' "$file"
    sed -i 's|^#include "CL|#include "../CL|g' "$file"
done

# Fix Spackets/LS - SG includes
find "${BASE_DIR}/Spackets/LS" -name "*.cpp" -type f | while read file; do
    sed -i 's|^#include "SG|#include "../SG|g' "$file"
done

echo "=== Done ==="

