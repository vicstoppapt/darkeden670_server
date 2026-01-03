#!/bin/bash
# Script to copy packet implementations from BASE directory to GS
# This prioritizes the base directory which has the original implementations
# from the 10+ year old game

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/dev-workstation/src/Core/Gpackets"
GS_DIR="$SRC_DIR/GS"

echo "=========================================="
echo "Copying BASE implementations to GS"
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
echo "Found $TOTAL empty files in GS"
echo ""

# Count how many exist in base (using relative paths from GS directory)
BASE_COUNT=0
LS_COUNT=0
SS_COUNT=0
MISSING=0

for file in $EMPTY_FILES; do
    BASENAME=$(basename "$file")
    # From GS directory: ../ = base, ../LS/ = LS, ../SS/ = SS
    BASE_FILE="../$BASENAME"
    LS_FILE="../LS/$BASENAME"
    SS_FILE="../SS/$BASENAME"
    
    if [ -f "$BASE_FILE" ] && [ -s "$BASE_FILE" ]; then
        BASE_COUNT=$((BASE_COUNT + 1))
    elif [ -f "$LS_FILE" ] && [ -s "$LS_FILE" ]; then
        LS_COUNT=$((LS_COUNT + 1))
    elif [ -f "$SS_FILE" ] && [ -s "$SS_FILE" ]; then
        SS_COUNT=$((SS_COUNT + 1))
    else
        MISSING=$((MISSING + 1))
    fi
done

echo "Analysis:"
echo "  Available in BASE: $BASE_COUNT"
echo "  Available in LS:   $LS_COUNT"
echo "  Available in SS:   $SS_COUNT"
echo "  Missing entirely:  $MISSING"
echo ""

FIXED=0
FAILED=0

for file in $EMPTY_FILES; do
    BASENAME=$(basename "$file")
    # From GS directory: ../ = base, ../LS/ = LS, ../SS/ = SS
    BASE_FILE="../$BASENAME"
    LS_FILE="../LS/$BASENAME"
    SS_FILE="../SS/$BASENAME"
    
    SOURCE_FILE=""
    SOURCE_TYPE=""
    
    # Priority: BASE first (original implementations), then LS, then SS
    if [ -f "$BASE_FILE" ] && [ -s "$BASE_FILE" ]; then
        SOURCE_FILE="$BASE_FILE"
        SOURCE_TYPE="BASE"
    elif [ -f "$LS_FILE" ] && [ -s "$LS_FILE" ]; then
        SOURCE_FILE="$LS_FILE"
        SOURCE_TYPE="LS"
    elif [ -f "$SS_FILE" ] && [ -s "$SS_FILE" ]; then
        SOURCE_FILE="$SS_FILE"
        SOURCE_TYPE="SS"
    fi
    
    if [ -n "$SOURCE_FILE" ]; then
        # Copy and fix include paths
        # Base uses: #include "GCXXX.h"
        # GS needs:  #include "../GCXXX.h"
        sed 's|#include "\([^"]*\)"|#include "../\1"|g' "$SOURCE_FILE" > "$file"
        FIXED=$((FIXED + 1))
        if [ $((FIXED % 50)) -eq 0 ]; then
            echo "Fixed $FIXED files... (from $SOURCE_TYPE)"
        fi
    else
        FAILED=$((FAILED + 1))
        if [ $FAILED -le 20 ]; then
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
    echo "Note: $FAILED files may be GS-specific and need manual implementation"
    echo "      or may not be used in the gameserver build"
fi

