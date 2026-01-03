#!/bin/bash
# Fix slist usage in skill files - replace with list

cd dev-workstation/src/server/gameserver/skill

# Find all .cpp files with slist
find . -name "*.cpp" -type f | while read file; do
    if grep -q "slist" "$file"; then
        echo "Fixing: $file"
        # Replace all variations of slist with list
        sed -i 's/slist<Object\*>/list<Object*>/g' "$file"
        sed -i 's/slist<Object\*>::const_iterator/list<Object*>::const_iterator/g' "$file"
        sed -i 's/slist<Object\*>::iterator/list<Object*>::iterator/g' "$file"
        # Also handle cases with spaces
        sed -i 's/const slist<Object\*>&/const list<Object*>&/g' "$file"
        sed -i 's/for(slist<Object\*>::const_iterator/for(list<Object*>::const_iterator/g' "$file"
        sed -i 's/for(slist<Object\*>::iterator/for(list<Object*>::iterator/g' "$file"
    fi
done

echo "Done fixing slist in skill files"

