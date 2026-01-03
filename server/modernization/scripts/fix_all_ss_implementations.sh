#!/bin/bash
# Copy all missing implementations to SS directories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Copying all missing implementations to SS directories..."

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
    fi
}

# Fix Gpackets/SS - copy all .cpp files
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    cd "$CORE_DIR/Gpackets"
    count=0
    for base_file in *.cpp; do
        if [ -f "$base_file" ] && [ "$base_file" != "Makefile" ]; then
            ss_file="SS/$base_file"
            if [ ! -f "$ss_file" ] || [ ! -s "$ss_file" ]; then
                copy_and_fix "$base_file" "$ss_file"
                count=$((count + 1))
            fi
        fi
    done
    echo "Fixed $count Gpackets/SS files"
fi

# Fix Cpackets/SS - copy all .cpp files
if [ -d "$CORE_DIR/Cpackets/SS" ]; then
    cd "$CORE_DIR/Cpackets"
    count=0
    for base_file in *.cpp; do
        if [ -f "$base_file" ] && [ "$base_file" != "Makefile" ]; then
            ss_file="SS/$base_file"
            if [ ! -f "$ss_file" ] || [ ! -s "$ss_file" ]; then
                copy_and_fix "$base_file" "$ss_file"
                count=$((count + 1))
            fi
        fi
    done
    echo "Fixed $count Cpackets/SS files"
fi

# Fix Spackets/SS - copy all .cpp files
if [ -d "$CORE_DIR/Spackets/SS" ]; then
    cd "$CORE_DIR/Spackets"
    count=0
    for base_file in *.cpp; do
        if [ -f "$base_file" ] && [ "$base_file" != "Makefile" ]; then
            ss_file="SS/$base_file"
            if [ ! -f "$ss_file" ] || [ ! -s "$ss_file" ]; then
                copy_and_fix "$base_file" "$ss_file"
                count=$((count + 1))
            fi
        fi
    done
    echo "Fixed $count Spackets/SS files"
fi

echo "Done copying all missing implementations to SS directories."

