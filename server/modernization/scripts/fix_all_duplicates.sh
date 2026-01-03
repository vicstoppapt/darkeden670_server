#!/bin/bash
# Script to find and remove all duplicate constructors

BASE_DIR="dev-workstation/src/Core"

echo "=== Finding files with duplicate constructors ==="

# Find all files with duplicate constructors
find "${BASE_DIR}/Gpackets/LS" "${BASE_DIR}/Cpackets/LS" "${BASE_DIR}/Spackets/LS" -name "*.cpp" -type f | while read file; do
    class_name=$(basename "$file" .cpp)
    
    # Count constructor definitions (not declarations in headers)
    count=$(grep -c "^${class_name}::${class_name}()" "$file" 2>/dev/null || echo "0")
    
    if [ "$count" -gt 1 ]; then
        echo "Fixing $class_name (found $count constructors)"
        
        # Remove all but the first constructor definition
        awk -v class="$class_name" '
        BEGIN { found_first = 0; in_constructor = 0; brace_count = 0; skip = 0 }
        /^[[:space:]]*[A-Za-z_][A-Za-z0-9_]*::[A-Za-z_][A-Za-z0-9_]*\(\)/ {
            if (match($0, "^[[:space:]]*" class "::" class "\\(\\)")) {
                if (found_first == 0) {
                    found_first = 1
                    in_constructor = 1
                    brace_count = 0
                    print
                    next
                } else {
                    skip = 1
                    in_constructor = 1
                    brace_count = 0
                    next
                }
            }
        }
        {
            if (skip) {
                brace_count += gsub(/{/, "&")
                brace_count -= gsub(/}/, "&")
                if (brace_count <= 0 && /}/) {
                    skip = 0
                    in_constructor = 0
                }
                next
            }
            print
        }
        ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
    fi
done

echo ""
echo "=== Removing constructors for classes without explicit declarations ==="

# Remove constructors for classes that don't declare them (implicitly-declared error)
for file in "${BASE_DIR}/Gpackets/LS/GCAddWolf.cpp" "${BASE_DIR}/Gpackets/LS/GCAddInjuriousCreature.cpp"; do
    if [ -f "$file" ]; then
        class_name=$(basename "$file" .cpp)
        # Check if header doesn't declare constructor
        header_file="${BASE_DIR}/Gpackets/${class_name}.h"
        if [ -f "$header_file" ] && ! grep -q "${class_name}()" "$header_file"; then
            echo "Removing implicit constructor from $class_name"
            sed -i '/^[[:space:]]*'"${class_name}"'::'"${class_name}"'()/,/^[[:space:]]*}[[:space:]]*$/d' "$file"
        fi
    fi
done

echo "=== Done ==="

