#!/bin/bash
# Script #22: Fix ALL remaining vtable and constructor errors by copying base implementations

cd dev-workstation/src/Core

echo "=== Fixing ALL remaining vtable/constructor errors ==="
echo "This will copy base implementations for all missing packets in LS directories"

# Get list of all undefined references
ERRORS=$(timeout 300 ./build.sh allloginserver 2>&1 | grep -E 'undefined reference' | sed 's/.*undefined reference to `//' | sed "s/'.*//" | sort -u)

echo "Found errors for:"
echo "$ERRORS" | head -n 20
echo "..."

# Fix Cpackets/LS
cd Cpackets/LS
echo ""
echo "Fixing Cpackets/LS..."

# Extract CG packet names from errors
for err in $ERRORS; do
    if [[ "$err" == CG* ]]; then
        # Remove :: and everything after
        pktname=$(echo "$err" | sed 's/::.*//')
        if [ -f "../${pktname}.cpp" ] && [ ! -f "${pktname}.cpp" ] || [ ! -s "${pktname}.cpp" ]; then
            cp "../${pktname}.cpp" "${pktname}.cpp" 2>/dev/null
            if [ -f "${pktname}.cpp" ]; then
                sed -i 's|^#include "CG|#include "../CG|g' "${pktname}.cpp"
                sed -i 's|^#include "CL|#include "../CL|g' "${pktname}.cpp"
                echo "  Fixed: $pktname"
            fi
        fi
    fi
done

# Fix Lpackets/LS
cd ../../Lpackets/LS
echo ""
echo "Fixing Lpackets/LS..."

for err in $ERRORS; do
    if [[ "$err" == LC* ]] || [[ "$err" == LG* ]]; then
        pktname=$(echo "$err" | sed 's/::.*//')
        if [ -f "../${pktname}.cpp" ] && [ ! -f "${pktname}.cpp" ] || [ ! -s "${pktname}.cpp" ]; then
            cp "../${pktname}.cpp" "${pktname}.cpp" 2>/dev/null
            if [ -f "${pktname}.cpp" ]; then
                sed -i 's|^#include "LC|#include "../LC|g' "${pktname}.cpp"
                sed -i 's|^#include "LG|#include "../LG|g' "${pktname}.cpp"
                echo "  Fixed: $pktname"
            fi
        fi
    fi
done

# Fix Gpackets/LS
cd ../../Gpackets/LS
echo ""
echo "Fixing Gpackets/LS..."

for err in $ERRORS; do
    if [[ "$err" == GM* ]] || [[ "$err" == GL* ]]; then
        pktname=$(echo "$err" | sed 's/::.*//')
        if [ -f "../${pktname}.cpp" ] && [ ! -f "${pktname}.cpp" ] || [ ! -s "${pktname}.cpp" ]; then
            cp "../${pktname}.cpp" "${pktname}.cpp" 2>/dev/null
            if [ -f "${pktname}.cpp" ]; then
                sed -i 's|^#include "GM|#include "../GM|g' "${pktname}.cpp"
                sed -i 's|^#include "GL|#include "../GL|g' "${pktname}.cpp"
                sed -i 's|^#include "Datagram|#include "../Datagram|g' "${pktname}.cpp"
                echo "  Fixed: $pktname"
            fi
        fi
    fi
done

echo ""
echo "=== Done! ==="

