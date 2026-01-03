#!/bin/bash
# Script #23: Copy ALL missing implementations from base to LS directories

cd dev-workstation/src/Core

echo "=== Copying ALL missing implementations to LS directories ==="

# Function to copy and fix includes
copy_and_fix() {
    local src=$1
    local dst=$2
    local prefix=$3
    
    if [ -f "$src" ] && ([ ! -f "$dst" ] || [ ! -s "$dst" ]); then
        cp "$src" "$dst"
        # Fix includes based on prefix
        case "$prefix" in
            "CG"|"CL")
                sed -i 's|^#include "CG|#include "../CG|g' "$dst"
                sed -i 's|^#include "CL|#include "../CL|g' "$dst"
                ;;
            "SG")
                sed -i 's|^#include "SG|#include "../SG|g' "$dst"
                ;;
            "GM"|"GL")
                sed -i 's|^#include "GM|#include "../GM|g' "$dst"
                sed -i 's|^#include "GL|#include "../GL|g' "$dst"
                sed -i 's|^#include "Datagram|#include "../Datagram|g' "$dst"
                ;;
            "LC"|"LG")
                sed -i 's|^#include "LC|#include "../LC|g' "$dst"
                sed -i 's|^#include "LG|#include "../LG|g' "$dst"
                sed -i 's|^#include "Datagram|#include "../Datagram|g' "$dst"
                ;;
        esac
        echo "  Copied: $(basename $dst)"
    fi
}

# Fix Cpackets/LS
echo ""
echo "Fixing Cpackets/LS..."
cd Cpackets/LS
for f in ../*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        if [[ "$basename" == CG* ]] || [[ "$basename" == CL* ]]; then
            copy_and_fix "$f" "${basename}.cpp" "${basename:0:2}"
        fi
    fi
done

# Fix Spackets/LS
echo ""
echo "Fixing Spackets/LS..."
cd ../../Spackets/LS
for f in ../*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        if [[ "$basename" == SG* ]]; then
            copy_and_fix "$f" "${basename}.cpp" "SG"
        fi
    fi
done

# Fix Gpackets/LS (GM and GL only, GC are already handled)
echo ""
echo "Fixing Gpackets/LS (GM/GL packets)..."
cd ../../Gpackets/LS
for f in ../GM*.cpp ../GL*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        copy_and_fix "$f" "${basename}.cpp" "${basename:0:2}"
    fi
done

# Fix Lpackets/LS
echo ""
echo "Fixing Lpackets/LS..."
cd ../../Lpackets/LS
for f in ../LC*.cpp ../LG*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        copy_and_fix "$f" "${basename}.cpp" "${basename:0:2}"
    fi
done

echo ""
echo "=== Done! ==="

