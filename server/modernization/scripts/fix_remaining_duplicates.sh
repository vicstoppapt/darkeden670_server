#!/bin/bash
# Fix remaining duplicate constructors

cd dev-workstation/src/Core/Gpackets/LS

for f in GCAttackArmsOK4 GCAttackArmsOK5 GCAttackMeleeOK1 GCAttackMeleeOK2 GCAttackMeleeOK3 GCAttack GCBloodDrainOK1 GCBloodDrainOK2 GCBloodDrainOK3 GCCannotAdd; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GC|#include "../GC|g' "${f}.cpp"
        echo "Fixed $f"
    fi
done

echo "Done!"

