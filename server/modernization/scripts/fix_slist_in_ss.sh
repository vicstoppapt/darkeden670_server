#!/bin/bash
# Fix slist references in SS .cpp files (replace with std::list)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORE_DIR="$SCRIPT_DIR/dev-workstation/src/Core"

echo "Fixing slist references in SS directories..."

# Fix Gpackets/SS
if [ -d "$CORE_DIR/Gpackets/SS" ]; then
    echo "Fixing Gpackets/SS slist references..."
    find "$CORE_DIR/Gpackets/SS" -name "*.cpp" -type f | while read file; do
        sed -i 's/slist/std::list/g' "$file"
    done
fi

# Fix Cpackets/SS
if [ -d "$CORE_DIR/Cpackets/SS" ]; then
    echo "Fixing Cpackets/SS slist references..."
    find "$CORE_DIR/Cpackets/SS" -name "*.cpp" -type f | while read file; do
        sed -i 's/slist/std::list/g' "$file"
    done
fi

# Fix Spackets/SS
if [ -d "$CORE_DIR/Spackets/SS" ]; then
    echo "Fixing Spackets/SS slist references..."
    find "$CORE_DIR/Spackets/SS" -name "*.cpp" -type f | while read file; do
        sed -i 's/slist/std::list/g' "$file"
    done
fi

echo "Done fixing slist references in SS directories."

