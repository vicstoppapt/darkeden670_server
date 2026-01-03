#!/bin/bash
# Script to copy packet implementations from base Gpackets to GS directory
# for empty files

SRC_DIR="dev-workstation/src/Core/Gpackets"
GS_DIR="$SRC_DIR/GS"
BASE_DIR="$SRC_DIR"

echo "Fixing empty GS packet implementations..."
echo ""

cd "$GS_DIR"

# Find all empty .cpp files
EMPTY_FILES=$(find . -name '*.cpp' -size 0)

if [ -z "$EMPTY_FILES" ]; then
    echo "No empty files found!"
    exit 0
fi

COUNT=0
for file in $EMPTY_FILES; do
    BASENAME=$(basename "$file")
    BASE_FILE="$BASE_DIR/$BASENAME"
    
    if [ -f "$BASE_FILE" ] && [ -s "$BASE_FILE" ]; then
        echo "Copying $BASENAME..."
        # Copy and fix include path
        sed 's|#include "\([^"]*\)"|#include "../\1"|g' "$BASE_FILE" > "$file"
        COUNT=$((COUNT + 1))
    else
        echo "WARNING: Base file not found: $BASE_FILE"
    fi
done

echo ""
echo "Fixed $COUNT files"
echo ""

