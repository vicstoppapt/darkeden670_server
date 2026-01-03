#!/bin/bash
# Fix all hash_map includes in gameserver directory
# Replace <hash_map> with <ext/hash_map> and add using statement

find dev-workstation/src/server/gameserver -name "*.h" -o -name "*.cpp" | while read file; do
    # Skip files that already have ext/hash_map
    if grep -q "#include <ext/hash_map>" "$file" 2>/dev/null; then
        continue
    fi
    
    # Check if file uses hash_map
    if grep -q "hash_map" "$file" 2>/dev/null && grep -q "#include <hash_map>" "$file" 2>/dev/null; then
        echo "Fixing: $file"
        
        # Replace #include <hash_map> with #include <ext/hash_map> and add using
        sed -i 's|#include <hash_map>|#include <ext/hash_map>\nusing __gnu_cxx::hash_map;|g' "$file"
    fi
done

echo "Done fixing hash_map includes"

