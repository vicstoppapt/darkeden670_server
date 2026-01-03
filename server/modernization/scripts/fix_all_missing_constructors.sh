#!/bin/bash
# Script to auto-generate missing constructors for all packets

set -e

BASE_DIR="dev-workstation/src/Core"

echo "=== Finding and fixing missing constructors ==="

# Function to add constructor if missing
add_constructor() {
    local file="$1"
    local class_name="$2"
    
    # Check if constructor already exists
    if grep -q "${class_name}::${class_name}()" "$file"; then
        return 0
    fi
    
    # Check if file has any implementation
    if [ ! -s "$file" ] || ! grep -q "::" "$file"; then
        # File is empty or has no implementation, create full stub
        cat > "$file" << EOF
//////////////////////////////////////////////////////////////////////
// 
// Filename    : $(basename "$file")
// Written By  : Auto-generated
// Description : 
// 
//////////////////////////////////////////////////////////////////////

#include "../${class_name}.h"

//////////////////////////////////////////////////////////////////////
// constructor
//////////////////////////////////////////////////////////////////////
${class_name}::${class_name}() 
     throw ()
{
	__BEGIN_TRY
	__END_CATCH
}

//////////////////////////////////////////////////////////////////////
// destructor
//////////////////////////////////////////////////////////////////////
${class_name}::~${class_name}() 
    throw ()
{
	__BEGIN_TRY
	__END_CATCH
}
EOF
        echo "Created ${class_name}.cpp"
    else
        # File exists, add constructor at the beginning after includes
        local temp_file=$(mktemp)
        local in_includes=true
        local constructor_added=false
        
        while IFS= read -r line; do
            if [ "$in_includes" = true ] && [[ "$line" =~ ^[^/]*#include ]]; then
                echo "$line"
            elif [ "$in_includes" = true ] && [[ ! "$line" =~ ^[[:space:]]*$ ]] && [[ ! "$line" =~ ^[[:space:]]*// ]]; then
                in_includes=false
                if [ "$constructor_added" = false ]; then
                    echo ""
                    echo "//////////////////////////////////////////////////////////////////////"
                    echo "// constructor"
                    echo "//////////////////////////////////////////////////////////////////////"
                    echo "${class_name}::${class_name}() "
                    echo "     throw ()"
                    echo "{"
                    echo "	__BEGIN_TRY"
                    echo "	__END_CATCH"
                    echo "}"
                    echo ""
                    constructor_added=true
                fi
                echo "$line"
            else
                echo "$line"
            fi
        done < "$file" > "$temp_file"
        
        if [ "$constructor_added" = true ]; then
            mv "$temp_file" "$file"
            echo "Added constructor to ${class_name}.cpp"
        else
            rm "$temp_file"
        fi
    fi
}

# Process Gpackets
find "${BASE_DIR}/Gpackets" -maxdepth 1 -name "GC*.h" -type f | while read header_file; do
    class_name=$(basename "$header_file" .h)
    ls_file="${BASE_DIR}/Gpackets/LS/${class_name}.cpp"
    
    # Check if header declares constructor
    if grep -q "${class_name}()" "$header_file" && ! grep -q "inline.*${class_name}()" "$header_file"; then
        if [ ! -f "$ls_file" ] || ! grep -q "${class_name}::${class_name}()" "$ls_file" 2>/dev/null; then
            add_constructor "$ls_file" "$class_name"
        fi
    fi
done

# Process Cpackets
find "${BASE_DIR}/Cpackets" -maxdepth 1 -name "CG*.h" -type f | while read header_file; do
    class_name=$(basename "$header_file" .h)
    ls_file="${BASE_DIR}/Cpackets/LS/${class_name}.cpp"
    
    if grep -q "${class_name}()" "$header_file" && ! grep -q "inline.*${class_name}()" "$header_file"; then
        if [ ! -f "$ls_file" ] || ! grep -q "${class_name}::${class_name}()" "$ls_file" 2>/dev/null; then
            add_constructor "$ls_file" "$class_name"
        fi
    fi
done

find "${BASE_DIR}/Cpackets" -maxdepth 1 -name "CL*.h" -type f | while read header_file; do
    class_name=$(basename "$header_file" .h)
    ls_file="${BASE_DIR}/Cpackets/LS/${class_name}.cpp"
    
    if grep -q "${class_name}()" "$header_file" && ! grep -q "inline.*${class_name}()" "$header_file"; then
        if [ ! -f "$ls_file" ] || ! grep -q "${class_name}::${class_name}()" "$ls_file" 2>/dev/null; then
            add_constructor "$ls_file" "$class_name"
        fi
    fi
done

# Process Spackets
find "${BASE_DIR}/Spackets" -maxdepth 1 -name "SG*.h" -type f | while read header_file; do
    class_name=$(basename "$header_file" .h)
    ls_file="${BASE_DIR}/Spackets/LS/${class_name}.cpp"
    
    if grep -q "${class_name}()" "$header_file" && ! grep -q "inline.*${class_name}()" "$header_file"; then
        if [ ! -f "$ls_file" ] || ! grep -q "${class_name}::${class_name}()" "$ls_file" 2>/dev/null; then
            add_constructor "$ls_file" "$class_name"
        fi
    fi
done

echo ""
echo "=== Fixing include paths ==="
find "${BASE_DIR}/Gpackets/LS" -name "*.cpp" -type f -exec sed -i 's|^#include "GC|#include "../GC|g' {} \;
find "${BASE_DIR}/Cpackets/LS" -name "*.cpp" -type f -exec sed -i 's|^#include "CG|#include "../CG|g' {} \;
find "${BASE_DIR}/Cpackets/LS" -name "*.cpp" -type f -exec sed -i 's|^#include "CL|#include "../CL|g' {} \;
find "${BASE_DIR}/Spackets/LS" -name "*.cpp" -type f -exec sed -i 's|^#include "SG|#include "../SG|g' {} \;

echo "=== Done ==="
