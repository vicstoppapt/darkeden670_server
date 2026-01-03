#!/bin/bash
# Fix final remaining errors

cd dev-workstation/src/Core/Gpackets/LS

# Get list of files with errors from build output
ERROR_FILES=$(cd ../../../../.. && timeout 300 ./build.sh allloginserver 2>&1 | grep -E '(error:|redefinition|implicitly-declared)' | sed 's/:.*error:/:/' | sed 's/^.*\///' | sed 's/\.cpp:.*//' | sort -u)

for f in $ERROR_FILES; do
    if [ -f "../${f}.cpp" ]; then
        # Copy from base and fix includes
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GC|#include "../GC|g' "${f}.cpp"
        echo "Fixed: $f"
    elif [ -f "${f}.cpp" ]; then
        # Remove implicit constructor
        sed -i '/^[[:space:]]*'"${f}"'::'"${f}"'()/,/^[[:space:]]*}[[:space:]]*$/d' "${f}.cpp"
        echo "Removed implicit constructor: $f"
    fi
done

echo "Done!"

