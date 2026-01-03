#!/bin/bash
# Copy all GC* headers from base Gpackets to GS directory

cd /mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Gpackets

# Copy all GC*.h files to GS/ if they don't exist or are empty
for file in GC*.h; do
    if [ -f "$file" ]; then
        if [ ! -f "GS/$file" ] || [ ! -s "GS/$file" ]; then
            cp "$file" "GS/$file"
            echo "Copied $file"
        fi
    fi
done

echo "Done copying GC headers"

