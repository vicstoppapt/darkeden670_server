#!/bin/bash
# Script to proactively create missing LS implementations for GC packets

set -e

BASE_DIR="dev-workstation/src/Core/Gpackets"
LS_DIR="${BASE_DIR}/LS"

echo "=== Finding missing GC packet implementations ==="

# Find all GC packet headers (excluding subdirectories)
find "${BASE_DIR}" -maxdepth 1 -name "GC*.h" -type f | while read header_file; do
    base_name=$(basename "${header_file}" .h)
    ls_file="${LS_DIR}/${base_name}.cpp"
    
    # Check if LS implementation exists and is non-empty
    if [ ! -f "${ls_file}" ] || [ ! -s "${ls_file}" ]; then
        echo "Missing or empty: ${base_name}.cpp"
        
        # Check if base implementation exists
        base_file="${BASE_DIR}/${base_name}.cpp"
        if [ -f "${base_file}" ]; then
            echo "  -> Copying from base implementation"
            cp "${base_file}" "${ls_file}"
        else
            echo "  -> Need to create from header"
        fi
    fi
done

echo ""
echo "=== Finding missing GC packet constructors ==="

# Check for classes that need constructors
find "${LS_DIR}" -name "GC*.cpp" -type f | while read cpp_file; do
    base_name=$(basename "${cpp_file}" .cpp)
    header_file="${BASE_DIR}/${base_name}.h"
    
    if [ -f "${header_file}" ]; then
        # Check if header declares constructor
        if grep -q "${base_name}()" "${header_file}"; then
            # Check if cpp file has constructor
            if ! grep -q "${base_name}::${base_name}()" "${cpp_file}"; then
                echo "Missing constructor: ${base_name}"
            fi
        fi
    fi
done

echo ""
echo "=== Done ==="

