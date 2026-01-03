#!/bin/bash
# Fix all remaining duplicate constructors and implicit declarations

cd dev-workstation/src/Core/Gpackets/LS

# Files with duplicate constructors - copy from base
for f in GCChangeShape GCCrossCounterOK1 GCCrossCounterOK2 GCCrossCounterOK3 GCDeleteEffectFromTile GCChangeInventoryItemNum GCCastingSkill; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GC|#include "../GC|g' "${f}.cpp"
        echo "Fixed duplicate: $f"
    fi
done

# Files with implicit constructors - remove constructor definition
for f in GCCannotUse GCChangeWeather GCCreatureDied GCDeleteandPickUpOK GCChangeDarkLight; do
    if [ -f "${f}.cpp" ]; then
        # Remove constructor if it exists
        sed -i '/^[[:space:]]*'"${f}"'::'"${f}"'()/,/^[[:space:]]*}[[:space:]]*$/d' "${f}.cpp"
        echo "Removed implicit constructor: $f"
    fi
done

echo "Done!"

