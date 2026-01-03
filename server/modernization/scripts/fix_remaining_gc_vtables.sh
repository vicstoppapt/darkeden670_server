#!/bin/bash
# Script #27: Fix remaining GC packet vtable errors by ensuring constructors exist

cd dev-workstation/src/Core/Gpackets/LS

echo "=== Fixing remaining GC packet vtable errors ==="

# List of packets with vtable errors
PACKETS=(
    "GCAddEffect"
    "GCAddEffectToTile"
    "GCAddGearToInventory"
    "GCAddGearToZone"
    "GCAddMonster"
    "GCAddMonsterFromBurrowing"
    "GCAddMonsterFromTransformation"
    "GCAddInstalledMineToZone"
    "GCAddNewItemToZone"
    "GCDownSkillOK"
)

count=0

for pkt in "${PACKETS[@]}"; do
    if [ -f "../${pkt}.cpp" ] && [ -s "../${pkt}.cpp" ]; then
        # Check if LS file exists and has content
        if [ ! -f "${pkt}.cpp" ] || [ ! -s "${pkt}.cpp" ]; then
            # Copy base implementation
            cp "../${pkt}.cpp" "${pkt}.cpp"
            # Fix includes
            sed -i 's|^#include "GC|#include "../GC|g' "${pkt}.cpp"
            sed -i 's|^#include "Packet|#include "../Packet|g' "${pkt}.cpp"
            sed -i 's|^#include "Socket|#include "../Socket|g' "${pkt}.cpp"
            sed -i 's|^#include "Datagram|#include "../Datagram|g' "${pkt}.cpp"
            sed -i 's|^#include "Assert|#include "../../Assert|g' "${pkt}.cpp"
            echo "  ✓ Fixed: $pkt"
            ((count++))
        else
            # File exists, check if it has constructor
            if ! grep -q "${pkt}::${pkt}(" "${pkt}.cpp"; then
                # Check base file for constructor pattern
                if grep -q "${pkt}::${pkt}(" "../${pkt}.cpp"; then
                    # Copy just to be safe
                    cp "../${pkt}.cpp" "${pkt}.cpp"
                    sed -i 's|^#include "GC|#include "../GC|g' "${pkt}.cpp"
                    sed -i 's|^#include "Packet|#include "../Packet|g' "${pkt}.cpp"
                    sed -i 's|^#include "Socket|#include "../Socket|g' "${pkt}.cpp"
                    sed -i 's|^#include "Datagram|#include "../Datagram|g' "${pkt}.cpp"
                    sed -i 's|^#include "Assert|#include "../../Assert|g' "${pkt}.cpp"
                    echo "  ✓ Fixed: $pkt (added constructor)"
                    ((count++))
                fi
            fi
        fi
    fi
done

echo ""
echo "=== Done! Fixed $count files ==="

