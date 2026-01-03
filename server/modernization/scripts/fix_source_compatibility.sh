#!/bin/bash
# fix_source_compatibility.sh - Fix all STLPort and compatibility issues in source code
# This script proactively fixes known compatibility issues to prevent build errors

PROJECT_ROOT="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
SRC_DIR="$PROJECT_ROOT/dev-workstation/src"

echo "Fixing source code compatibility issues..."

# Fix 1: Replace all <slist> with <list> and update typedefs
echo "Fixing slist includes..."
find "$SRC_DIR" -type f \( -name "*.h" -o -name "*.cpp" \) | while read file; do
    if grep -q '#include\s*<slist>' "$file" 2>/dev/null; then
        # Replace include
        sed -i 's/#include\s*<slist>/#include <list>  \/\/ slist was STLPort-specific, using std::list as replacement (C++98 compatible)/' "$file"
        # Replace typedef slist with std::list
        sed -i 's/typedef\s\+slist</typedef std::list</g' "$file"
        sed -i 's/slist</std::list</g' "$file"
        echo "  Fixed: $file"
    fi
done

# Fix 2: Fix unqualified find() calls in list contexts - add std:: prefix
echo "Fixing unqualified find() calls..."
find "$SRC_DIR" -type f \( -name "*.cpp" -o -name "*.h" \) | while read file; do
    # Fix patterns like: list<Type*>::iterator itr = find(list.begin(), list.end(), item);
    # Only fix when it's clearly a list find, not map.find() or other methods
    if grep -qE 'list<[^>]*>::iterator.*find\(' "$file" 2>/dev/null; then
        # Add std:: prefix to find() when used with list iterators
        sed -i 's/\(list<[^>]*>::iterator[^=]*=\s*\)find(/\1std::find(/g' "$file"
        # Also fix in method bodies: find(m_List.begin()
        sed -i 's/\([^a-zA-Z_]\)find(\([^.]*\.begin()\)/\1std::find(\2/g' "$file"
        
        # Add <algorithm> include if not present
        if ! grep -q '#include\s*<algorithm>' "$file" 2>/dev/null; then
            # Find the last #include line and add after it
            last_include=$(grep -n '^#include' "$file" | tail -1 | cut -d: -f1)
            if [ -n "$last_include" ]; then
                sed -i "${last_include}a#include <algorithm>  // for std::find()" "$file"
                echo "  Added <algorithm> to: $file"
            fi
        fi
        echo "  Fixed find() in: $file"
    fi
done

echo "Source code compatibility fixes complete!"

