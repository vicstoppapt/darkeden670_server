#!/bin/bash
# Fix missing constructors and implementations in SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing missing constructors in SS directories..."

# Function to copy and fix includes
copy_and_fix() {
    local base_file="$1"
    local ss_file="$2"
    
    if [ -f "$base_file" ]; then
        cp "$base_file" "$ss_file"
        # Fix include paths - change "Filename.h" to "../Filename.h"
        sed -i 's|#include "\([^"]*\)\.h"|#include "../\1.h"|g' "$ss_file"
        # Fix SocketEncrypt paths
        sed -i 's|#include "../SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' "$ss_file"
        sed -i 's|#include "../SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' "$ss_file"
        # Fix SocketStream paths
        sed -i 's|#include "../SocketInputStream.h"|#include "../../SocketInputStream.h"|g' "$ss_file"
        sed -i 's|#include "../SocketOutputStream.h"|#include "../../SocketOutputStream.h"|g' "$ss_file"
        # Fix Assert path
        sed -i 's|#include "../Assert.h"|#include "../../Assert.h"|g' "$ss_file"
        # Fix slist
        sed -i 's/slist/std::list/g' "$ss_file"
        echo "Fixed: $ss_file"
    fi
}

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    cd "$CORE_DIR/Gpackets"
    for file in GCAttack GCAttackArmsOK1 GCAttackArmsOK2 GCAttackArmsOK3 GCAttackArmsOK4 GCAttackArmsOK5 GCAttackMeleeOK1 GCAttackMeleeOK2 GCAttackMeleeOK3 GCBloodDrainOK1 GCThrowBombOK1 GCThrowBombOK2 GCThrowBombOK3 GCAddVampire GCAddVampireCorpse GCAddVampireFromBurrowing GCAddVampireFromTransformation GCAddWolf; do
        if [ ! -f "SS/${file}.cpp" ] || [ ! -s "SS/${file}.cpp" ]; then
            copy_and_fix "${file}.cpp" "SS/${file}.cpp"
        fi
    done
fi

# Fix Spackets/SS
if [ -d "$CORE_DIR/Spackets/SS" ]; then
    cd "$CORE_DIR/Spackets"
    for file in SGExpelGuildMemberOK; do
        if [ ! -f "SS/${file}.cpp" ] || [ ! -s "SS/${file}.cpp" ]; then
            copy_and_fix "${file}.cpp" "SS/${file}.cpp"
        fi
    done
fi

echo "Done fixing missing constructors in SS directories."

