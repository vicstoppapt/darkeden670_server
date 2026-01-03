#!/bin/bash
# Script to automatically copy packet implementations from LS/SS to GS
# for all empty .cpp files in the GS directory

SRC_DIR="dev-workstation/src/Core/Gpackets"
GS_DIR="$SRC_DIR/GS"
LS_DIR="$SRC_DIR/LS"
SS_DIR="$SRC_DIR/SS"
BASE_DIR="$SRC_DIR"

echo "=========================================="
echo "Fixing all empty GS packet implementations"
echo "=========================================="
echo ""

cd "$GS_DIR" || exit 1

# Find all empty .cpp files
EMPTY_FILES=$(find . -name '*.cpp' -size 0)

if [ -z "$EMPTY_FILES" ]; then
    echo "No empty files found!"
    exit 0
fi

TOTAL=$(echo "$EMPTY_FILES" | wc -l)
echo "Found $TOTAL empty files"
echo ""

FIXED=0
FAILED=0

for file in $EMPTY_FILES; do
    BASENAME=$(basename "$file")
    LS_FILE="$LS_DIR/$BASENAME"
    SS_FILE="$SS_DIR/$BASENAME"
    BASE_FILE="$BASE_DIR/$BASENAME"
    
    SOURCE_FILE=""
    
    # Try LS first, then SS, then base
    if [ -f "$LS_FILE" ] && [ -s "$LS_FILE" ]; then
        SOURCE_FILE="$LS_FILE"
    elif [ -f "$SS_FILE" ] && [ -s "$SS_FILE" ]; then
        SOURCE_FILE="$SS_FILE"
    elif [ -f "$BASE_FILE" ] && [ -s "$BASE_FILE" ]; then
        SOURCE_FILE="$BASE_FILE"
    fi
    
    if [ -n "$SOURCE_FILE" ]; then
        # Copy and fix include paths
        sed 's|#include "\([^"]*\)"|#include "../\1"|g' "$SOURCE_FILE" > "$file"
        FIXED=$((FIXED + 1))
        if [ $((FIXED % 50)) -eq 0 ]; then
            echo "Fixed $FIXED files..."
        fi
    else
        FAILED=$((FAILED + 1))
        if [ $FAILED -le 10 ]; then
            echo "WARNING: No source found for $BASENAME"
        fi
    fi
done

echo ""
echo "=========================================="
echo "Summary:"
echo "  Fixed: $FIXED files"
echo "  Failed: $FAILED files"
echo "=========================================="

if [ $FAILED -gt 0 ]; then
    echo ""
    echo "Note: Some files may be GS-specific and need manual implementation"
fi

