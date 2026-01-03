#!/bin/bash
# Script to create missing constructors for all packets

set -e

BASE_DIR="dev-workstation/src/Core"

echo "=== Creating missing constructors ==="

# Function to create constructor if missing
create_constructor() {
    local class_name=$1
    local header_file=$2
    local cpp_file=$3
    
    # Check if constructor is declared in header
    if grep -q "${class_name}()" "$header_file" 2>/dev/null; then
        # Check if constructor exists in cpp file
        if [ ! -f "$cpp_file" ] || ! grep -q "${class_name}::${class_name}()" "$cpp_file" 2>/dev/null; then
            # Check if constructor is inline in header
            if ! grep -q "${class_name}()" "$header_file" | grep -q "{" 2>/dev/null; then
                echo "Creating constructor for ${class_name}"
                
                # Create or append to cpp file
                if [ ! -f "$cpp_file" ]; then
                    cat > "$cpp_file" << EOF
//////////////////////////////////////////////////////////////////////
// 
// Filename    : $(basename $cpp_file)
// Written By  : Auto-generated
// Description : 
// 
//////////////////////////////////////////////////////////////////////

#include "$(basename $header_file | sed 's|^|../|')"

${class_name}::${class_name}() throw()
{
	__BEGIN_TRY
	__END_CATCH
}

${class_name}::~${class_name}() throw()
{
	__BEGIN_TRY
	__END_CATCH
}
EOF
                else
                    # Append constructor if file exists
                    if ! grep -q "${class_name}::${class_name}()" "$cpp_file"; then
                        cat >> "$cpp_file" << EOF

${class_name}::${class_name}() throw()
{
	__BEGIN_TRY
	__END_CATCH
}
EOF
                    fi
                fi
            fi
        fi
    fi
}

# Process GC packets
find "${BASE_DIR}/Gpackets" -maxdepth 1 -name "GC*.h" -type f | while read header_file; do
    class_name=$(basename "$header_file" .h)
    cpp_file="${BASE_DIR}/Gpackets/LS/${class_name}.cpp"
    
    # Check if header declares constructor
    if grep -q "${class_name}()" "$header_file"; then
        create_constructor "$class_name" "$header_file" "$cpp_file"
    fi
done

# Process CG packets
find "${BASE_DIR}/Cpackets" -maxdepth 1 -name "CG*.h" -type f | while read header_file; do
    class_name=$(basename "$header_file" .h)
    cpp_file="${BASE_DIR}/Cpackets/LS/${class_name}.cpp"
    
    if grep -q "${class_name}()" "$header_file"; then
        create_constructor "$class_name" "$header_file" "$cpp_file"
    fi
done

echo "=== Done ==="

