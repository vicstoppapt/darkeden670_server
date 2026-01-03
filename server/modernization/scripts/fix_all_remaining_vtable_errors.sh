#!/bin/bash
# Script #28: Fix ALL remaining vtable errors by copying complete implementations

cd dev-workstation/src/Core

echo "=== Fixing ALL remaining vtable errors ==="
echo "This will copy complete implementations for all packets with vtable errors"
echo ""

# Function to copy and fix includes
copy_and_fix() {
    local src=$1
    local dst=$2
    local prefix=$3
    
    if [ -f "$src" ] && [ -s "$src" ]; then
        # Always copy to ensure complete implementation
        cp "$src" "$dst"
        # Fix includes based on prefix
        case "$prefix" in
            "CG"|"CL")
                sed -i 's|^#include "CG|#include "../CG|g' "$dst"
                sed -i 's|^#include "CL|#include "../CL|g' "$dst"
                sed -i 's|^#include "Packet|#include "../Packet|g' "$dst"
                sed -i 's|^#include "Socket|#include "../Socket|g' "$dst"
                sed -i 's|^#include "Datagram|#include "../Datagram|g' "$dst"
                sed -i 's|^#include "Assert|#include "../../Assert|g' "$dst"
                ;;
            "SG")
                sed -i 's|^#include "SG|#include "../SG|g' "$dst"
                sed -i 's|^#include "Packet|#include "../Packet|g' "$dst"
                sed -i 's|^#include "Socket|#include "../Socket|g' "$dst"
                sed -i 's|^#include "Assert|#include "../../Assert|g' "$dst"
                ;;
            "GC")
                sed -i 's|^#include "GC|#include "../GC|g' "$dst"
                sed -i 's|^#include "Packet|#include "../Packet|g' "$dst"
                sed -i 's|^#include "Socket|#include "../Socket|g' "$dst"
                sed -i 's|^#include "Datagram|#include "../Datagram|g' "$dst"
                sed -i 's|^#include "Assert|#include "../../Assert|g' "$dst"
                ;;
        esac
        return 0
    fi
    return 1
}

# Fix Gpackets/LS - GC packets
echo "Fixing Gpackets/LS (GC packets)..."
cd Gpackets/LS
count=0
for f in ../GC*.cpp; do
    if [ -f "$f" ] && [ -s "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp" "GC"; then
            ((count++))
        fi
    fi
done
echo "  Fixed $count GC packet files"
echo ""

# Fix Cpackets/LS - CG packets
echo "Fixing Cpackets/LS (CG packets)..."
cd ../../Cpackets/LS
count=0
for f in ../CG*.cpp; do
    if [ -f "$f" ] && [ -s "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp" "CG"; then
            ((count++))
        fi
    fi
done
echo "  Fixed $count CG packet files"
echo ""

# Fix Spackets/LS - SG packets
echo "Fixing Spackets/LS (SG packets)..."
cd ../../Spackets/LS
count=0
for f in ../SG*.cpp; do
    if [ -f "$f" ] && [ -s "$f" ]; then
        basename=$(basename "$f" .cpp)
        if copy_and_fix "$f" "${basename}.cpp" "SG"; then
            ((count++))
        fi
    fi
done
echo "  Fixed $count SG packet files"
echo ""

echo "=== Done! ==="

