#!/bin/bash
# Script to remove duplicate constructor definitions

set -e

BASE_DIR="dev-workstation/src/Core"

echo "=== Removing duplicate constructors ==="

remove_duplicates() {
    local file="$1"
    local class_name="$2"
    
    # Check if file has duplicate constructors
    local count=$(grep -c "${class_name}::${class_name}()" "$file" 2>/dev/null || echo "0")
    
    if [ "$count" -gt 1 ]; then
        echo "Fixing duplicates in $(basename "$file")"
        
        # Create temp file
        local temp_file=$(mktemp)
        local seen_constructor=false
        local in_constructor=false
        local brace_count=0
        
        while IFS= read -r line; do
            # Check if this is a constructor definition
            if [[ "$line" =~ ${class_name}::${class_name}\(\) ]]; then
                if [ "$seen_constructor" = false ]; then
                    seen_constructor=true
                    in_constructor=true
                    brace_count=0
                    echo "$line"
                else
                    # Skip duplicate constructor
                    in_constructor=true
                    brace_count=0
                    continue
                fi
            elif [ "$in_constructor" = true ]; then
                # Count braces to know when constructor ends
                brace_count=$((brace_count + $(echo "$line" | grep -o '{' | wc -l)))
                brace_count=$((brace_count - $(echo "$line" | grep -o '}' | wc -l)))
                
                if [ "$brace_count" -le 0 ] && [[ "$line" =~ } ]]; then
                    in_constructor=false
                fi
                
                if [ "$in_constructor" = true ]; then
                    continue
                else
                    echo "$line"
                fi
            else
                echo "$line"
            fi
        done < "$file" > "$temp_file"
        
        mv "$temp_file" "$file"
    fi
}

# Process all LS files
find "${BASE_DIR}/Gpackets/LS" -name "GC*.cpp" -type f | while read file; do
    class_name=$(basename "$file" .cpp)
    remove_duplicates "$file" "$class_name"
done

find "${BASE_DIR}/Cpackets/LS" -name "CG*.cpp" -type f | while read file; do
    class_name=$(basename "$file" .cpp)
    remove_duplicates "$file" "$class_name"
done

find "${BASE_DIR}/Cpackets/LS" -name "CL*.cpp" -type f | while read file; do
    class_name=$(basename "$file" .cpp)
    remove_duplicates "$file" "$class_name"
done

find "${BASE_DIR}/Spackets/LS" -name "SG*.cpp" -type f | while read file; do
    class_name=$(basename "$file" .cpp)
    remove_duplicates "$file" "$class_name"
done

echo "=== Done ==="
