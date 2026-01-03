#!/bin/bash
# Script to add -Wno-deprecated to all Makefiles to suppress deprecation warnings

echo "Adding -Wno-deprecated to all Makefiles..."
echo ""

# Find all Makefiles (excluding backup files)
find /mnt/c/games/DarkEdenv670/server/dev-workstation/src -name "Makefile" -not -name "*.bak*" -not -name "*.depfix*" | while read makefile; do
    # Check if the Makefile has CCFLAGS with -Wall but not -Wno-deprecated
    if grep -q "CCFLAGS.*-Wall" "$makefile" && ! grep -q "CCFLAGS.*-Wno-deprecated" "$makefile"; then
        echo "Updating: $makefile"
        # Use sed to add -Wno-deprecated after -Wall
        sed -i 's/CCFLAGS = -Wall/CCFLAGS = -Wall -Wno-deprecated/g' "$makefile"
        sed -i 's/CCFLAGS = -Wall -std/CCFLAGS = -Wall -Wno-deprecated -std/g' "$makefile"
    fi
done

echo ""
echo "Done! All Makefiles updated."

