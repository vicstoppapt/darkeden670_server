#!/bin/bash
# Script #18: Fix handler include paths

cd dev-workstation/src/Core

echo "=== Fixing handler include paths ==="

# Fix Cpackets handlers
cd Cpackets/LS
for f in *Handler.cpp; do
    if [ -f "$f" ]; then
        # Get packet name (remove Handler.cpp)
        packetname=${f%Handler.cpp}
        
        # Fix include paths
        sed -i 's|^#include "CG|#include "../CG|g' "$f"
        sed -i 's|^#include "CL|#include "../CL|g' "$f"
        sed -i 's|^#include "SG|#include "../SG|g' "$f"
        
        # Add Player.h include if not present
        if ! grep -q "Player.h" "$f"; then
            # Add after first include
            sed -i '0,/^#include/a #include "../../../server/Player.h"' "$f"
        else
            # Fix existing Player.h include
            sed -i 's|#include "Player\.h"|#include "../../../server/Player.h"|g' "$f"
            sed -i 's|#include "../../Player\.h"|#include "../../../server/Player.h"|g' "$f"
        fi
        
        echo "  Fixed: $f"
    fi
done

# Fix Spackets handlers
cd ../../Spackets/LS
for f in *Handler.cpp; do
    if [ -f "$f" ]; then
        # Fix include paths
        sed -i 's|^#include "SG|#include "../SG|g' "$f"
        
        # Add Player.h include if not present
        if ! grep -q "Player.h" "$f"; then
            sed -i '0,/^#include/a #include "../../../server/Player.h"' "$f"
        else
            sed -i 's|#include "Player\.h"|#include "../../../server/Player.h"|g' "$f"
            sed -i 's|#include "../../Player\.h"|#include "../../../server/Player.h"|g' "$f"
        fi
        
        echo "  Fixed: $f"
    fi
done

echo ""
echo "=== Done! ==="

