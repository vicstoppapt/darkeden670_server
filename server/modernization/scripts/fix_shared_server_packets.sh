#!/bin/bash
# Fix missing packet implementations for Shared Server (SS)
# Similar to what we did for Login Server (LS)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing Shared Server packet implementations..."

# Function to copy implementation if missing or empty
copy_if_missing() {
    local base_file="$1"
    local ss_file="$2"
    
    if [ ! -f "$ss_file" ] || [ ! -s "$ss_file" ]; then
        if [ -f "$base_file" ]; then
            echo "Copying $base_file -> $ss_file"
            cp "$base_file" "$ss_file"
            # Fix include paths
            sed -i 's|#include "\([^"]*\)\.h"|#include "../\1.h"|g' "$ss_file"
            sed -i 's|#include "../\([^"]*\)\.h"|#include "../\1.h"|g' "$ss_file"
        fi
    fi
}

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    echo "Processing Gpackets/SS..."
    for base_file in "$CORE_DIR/Gpackets"/*.cpp; do
        if [ -f "$base_file" ]; then
            basename=$(basename "$base_file")
            ss_file="$CORE_DIR/Gpackets/SS/$basename"
            copy_if_missing "$base_file" "$ss_file"
        fi
    done
fi

# Fix Cpackets/SS
if [ -d "$CORE_DIR/Cpackets/SS" ]; then
    echo "Processing Cpackets/SS..."
    for base_file in "$CORE_DIR/Cpackets"/*.cpp; do
        if [ -f "$base_file" ]; then
            basename=$(basename "$base_file")
            ss_file="$CORE_DIR/Cpackets/SS/$basename"
            copy_if_missing "$base_file" "$ss_file"
        fi
    done
fi

# Fix Spackets/SS
if [ -d "$CORE_DIR/Spackets/SS" ]; then
    echo "Processing Spackets/SS..."
    for base_file in "$CORE_DIR/Spackets"/*.cpp; do
        if [ -f "$base_file" ]; then
            basename=$(basename "$base_file")
            ss_file="$CORE_DIR/Spackets/SS/$basename"
            copy_if_missing "$base_file" "$ss_file"
        fi
    done
fi

echo "Done fixing Shared Server packet implementations."

