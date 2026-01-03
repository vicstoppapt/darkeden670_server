#!/bin/bash
# Simple script to remove duplicate constructor definitions

BASE_DIR="dev-workstation/src/Core"

echo "=== Removing duplicate constructors ==="

# Function to remove duplicate constructors from a file
fix_file() {
    local file="$1"
    local class_name="$2"
    
    # Use awk to remove duplicate constructor blocks
    awk -v class="$class_name" '
    BEGIN { in_constructor = 0; constructor_count = 0; brace_count = 0; skip_block = 0 }
    /^[[:space:]]*[A-Za-z_][A-Za-z0-9_]*::[A-Za-z_][A-Za-z0-9_]*\(\)/ {
        if (match($0, class "::" class "\\(\\)")) {
            constructor_count++
            if (constructor_count > 1) {
                skip_block = 1
                in_constructor = 1
                brace_count = 0
                next
            } else {
                in_constructor = 1
                brace_count = 0
            }
        }
    }
    {
        if (skip_block) {
            brace_count += gsub(/{/, "&")
            brace_count -= gsub(/}/, "&")
            if (brace_count <= 0 && /}/) {
                skip_block = 0
                in_constructor = 0
            }
            next
        }
        print
    }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
}

# Process all LS files
find "${BASE_DIR}/Gpackets/LS" -name "GC*.cpp" -type f | while read file; do
    class_name=$(basename "$file" .cpp)
    count=$(grep -c "${class_name}::${class_name}()" "$file" 2>/dev/null || echo "0")
    if [ "$count" -gt 1 ]; then
        echo "Fixing $class_name (found $count constructors)"
        fix_file "$file" "$class_name"
    fi
done

find "${BASE_DIR}/Cpackets/LS" -name "CG*.cpp" -o -name "CL*.cpp" | while read file; do
    class_name=$(basename "$file" .cpp)
    count=$(grep -c "${class_name}::${class_name}()" "$file" 2>/dev/null || echo "0")
    if [ "$count" -gt 1 ]; then
        echo "Fixing $class_name (found $count constructors)"
        fix_file "$file" "$class_name"
    fi
done

find "${BASE_DIR}/Spackets/LS" -name "SG*.cpp" -type f | while read file; do
    class_name=$(basename "$file" .cpp)
    count=$(grep -c "${class_name}::${class_name}()" "$file" 2>/dev/null || echo "0")
    if [ "$count" -gt 1 ]; then
        echo "Fixing $class_name (found $count constructors)"
        fix_file "$file" "$class_name"
    fi
done

echo "=== Done ==="
