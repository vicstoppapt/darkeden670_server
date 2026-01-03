#!/bin/bash
# Script to copy ALL missing implementations from base to LS directories

set -e

BASE_DIR="dev-workstation/src/Core"

echo "=== Copying all missing GC packet implementations ==="

# Copy all GC packets that exist in base but not in LS (or are empty)
find "${BASE_DIR}/Gpackets" -maxdepth 1 -name "GC*.cpp" -type f | while read base_file; do
    base_name=$(basename "${base_file}")
    ls_file="${BASE_DIR}/Gpackets/LS/${base_name}"
    
    if [ ! -f "${ls_file}" ] || [ ! -s "${ls_file}" ]; then
        echo "Copying ${base_name}"
        cp "${base_file}" "${ls_file}"
    fi
done

echo ""
echo "=== Fixing include paths ==="

# Fix all includes
find "${BASE_DIR}/Gpackets/LS" -name "*.cpp" -type f | while read file; do
    sed -i 's|^#include "GC|#include "../GC|g' "$file"
    sed -i 's/slist/std::list/g' "$file"
done

find "${BASE_DIR}/Cpackets/LS" -name "*.cpp" -type f | while read file; do
    sed -i 's|^#include "CG|#include "../CG|g' "$file"
    sed -i 's|^#include "CL|#include "../CL|g' "$file"
    sed -i 's/slist/std::list/g' "$file"
done

find "${BASE_DIR}/Spackets/LS" -name "*.cpp" -type f | while read file; do
    sed -i 's|^#include "SG|#include "../SG|g' "$file"
    sed -i 's/slist/std::list/g' "$file"
done

echo "=== Done ==="

