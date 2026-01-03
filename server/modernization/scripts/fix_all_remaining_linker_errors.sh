#!/bin/bash
# Script #24: Comprehensive fix for ALL remaining linker errors
# This script will copy ALL missing implementations from base directories to LS directories

cd dev-workstation/src/Core

echo "=== Fixing ALL remaining linker errors ==="
echo "This will copy missing implementations to LS directories"
echo ""

# Function to copy and fix includes
copy_and_fix() {
    local src=$1
    local dst=$2
    local prefix=$3
    
    if [ -f "$src" ]; then
        if [ ! -f "$dst" ] || [ ! -s "$dst" ]; then
            cp "$src" "$dst"
            # Fix includes based on prefix
            case "$prefix" in
                "CG"|"CL")
                    sed -i 's|^#include "CG|#include "../CG|g' "$dst"
                    sed -i 's|^#include "CL|#include "../CL|g' "$dst"
                    sed -i 's|^#include "Packet|#include "../Packet|g' "$dst"
                    sed -i 's|^#include "Socket|#include "../Socket|g' "$dst"
                    sed -i 's|^#include "Datagram|#include "../Datagram|g' "$dst"
                    ;;
                "SG")
                    sed -i 's|^#include "SG|#include "../SG|g' "$dst"
                    sed -i 's|^#include "Packet|#include "../Packet|g' "$dst"
                    sed -i 's|^#include "Socket|#include "../Socket|g' "$dst"
                    ;;
                "GM"|"GL")
                    sed -i 's|^#include "GM|#include "../GM|g' "$dst"
                    sed -i 's|^#include "GL|#include "../GL|g' "$dst"
                    sed -i 's|^#include "Datagram|#include "../Datagram|g' "$dst"
                    sed -i 's|^#include "Packet|#include "../Packet|g' "$dst"
                    ;;
                "LC"|"LG")
                    sed -i 's|^#include "LC|#include "../LC|g' "$dst"
                    sed -i 's|^#include "LG|#include "../LG|g' "$dst"
                    sed -i 's|^#include "Datagram|#include "../Datagram|g' "$dst"
                    sed -i 's|^#include "Packet|#include "../Packet|g' "$dst"
                    sed -i 's|^#include "Socket|#include "../Socket|g' "$dst"
                    ;;
            esac
            echo "  ✓ Copied: $(basename $dst)"
            return 0
        fi
    fi
    return 1
}

# Fix Cpackets/LS - Copy ALL CG and CL packets
echo "Fixing Cpackets/LS..."
cd Cpackets/LS
count=0
for f in ../CG*.cpp ../CL*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp" "${basename:0:2}"; then
            ((count++))
        fi
    fi
done
echo "  Fixed $count Cpackets files"
echo ""

# Fix Spackets/LS - Copy ALL SG packets
echo "Fixing Spackets/LS..."
cd ../../Spackets/LS
count=0
for f in ../SG*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp" "SG"; then
            ((count++))
        fi
    fi
done
echo "  Fixed $count Spackets files"
echo ""

# Fix Gpackets/LS - Copy ALL GM and GL packets (GC are already handled)
echo "Fixing Gpackets/LS (GM/GL packets)..."
cd ../../Gpackets/LS
count=0
for f in ../GM*.cpp ../GL*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp" "${basename:0:2}"; then
            ((count++))
        fi
    fi
done
echo "  Fixed $count Gpackets files"
echo ""

# Fix Lpackets/LS - Copy ALL LC and LG packets
echo "Fixing Lpackets/LS..."
cd ../../Lpackets/LS
count=0
for f in ../LC*.cpp ../LG*.cpp; do
    if [ -f "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp" "${basename:0:2}"; then
            ((count++))
        fi
    fi
done
echo "  Fixed $count Lpackets files"
echo ""

echo "=== Done! ==="
echo "All missing implementations have been copied to LS directories."

