#!/bin/bash
# Fix include paths in SS directories (similar to what we did for LS)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing include paths in SS directories..."

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    echo "Fixing Gpackets/SS includes..."
    find "$CORE_DIR/Gpackets/SS" -name "*.cpp" -type f | while read file; do
        # Fix SocketEncrypt paths
        sed -i 's|#include "../SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' "$file"
        sed -i 's|#include "../SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' "$file"
        # Fix SocketStream paths
        sed -i 's|#include "../SocketInputStream.h"|#include "../../SocketInputStream.h"|g' "$file"
        sed -i 's|#include "../SocketOutputStream.h"|#include "../../SocketOutputStream.h"|g' "$file"
        # Fix Assert path
        sed -i 's|#include "../Assert.h"|#include "../../Assert.h"|g' "$file"
    done
fi

# Fix Cpackets/SS
if [ -d "$CORE_DIR/Cpackets/SS" ]; then
    echo "Fixing Cpackets/SS includes..."
    find "$CORE_DIR/Cpackets/SS" -name "*.cpp" -type f | while read file; do
        sed -i 's|#include "../SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' "$file"
        sed -i 's|#include "../SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' "$file"
        sed -i 's|#include "../SocketInputStream.h"|#include "../../SocketInputStream.h"|g' "$file"
        sed -i 's|#include "../SocketOutputStream.h"|#include "../../SocketOutputStream.h"|g' "$file"
        sed -i 's|#include "../Assert.h"|#include "../../Assert.h"|g' "$file"
    done
fi

# Fix Spackets/SS
if [ -d "$CORE_DIR/Spackets/SS" ]; then
    echo "Fixing Spackets/SS includes..."
    find "$CORE_DIR/Spackets/SS" -name "*.cpp" -type f | while read file; do
        sed -i 's|#include "../SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' "$file"
        sed -i 's|#include "../SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' "$file"
        sed -i 's|#include "../SocketInputStream.h"|#include "../../SocketInputStream.h"|g' "$file"
        sed -i 's|#include "../SocketOutputStream.h"|#include "../../SocketOutputStream.h"|g' "$file"
        sed -i 's|#include "../Assert.h"|#include "../../Assert.h"|g' "$file"
    done
fi

echo "Done fixing SS include paths."

