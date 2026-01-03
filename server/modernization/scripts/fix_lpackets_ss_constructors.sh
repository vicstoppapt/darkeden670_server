#!/bin/bash
# Fix missing constructors in Lpackets/SS for shared server build
# These constructors are needed for vtable generation

cd "$(dirname "$0")/dev-workstation/src/Core/Lpackets" || exit 1

# List of Lpackets that need constructors
packets=(
    "LCCreatePCError"
    "LCCreatePCOK"
    "LCDeletePCError"
    "LCDeletePCOK"
    "LCLoginError"
    "LCLoginOK"
    "LCQueryResultPlayerID"
    "LCQueryResultCharacterName"
    "LCReconnect"
    "LCRegisterPlayerError"
    "LCRegisterPlayerOK"
    "LCSelectPCError"
    "LCSelectWorldError"
    "LCShowWebPage"
    "LCVersionCheckError"
    "LCVersionCheckOK"
    "LGIncomingConnection"
    "LGIncomingConnectionError"
    "LGIncomingConnectionOK"
    "LGKickCharacter"
)

# Add constructors to SS .cpp files
for packet in "${packets[@]}"; do
    cpp_file="SS/${packet}.cpp"
    if [ -f "$cpp_file" ]; then
        # Check if file is empty or missing constructor
        if [ ! -s "$cpp_file" ] || ! grep -q "${packet}::${packet}" "$cpp_file"; then
            echo "Adding constructor to $cpp_file"
            cat > "$cpp_file" << EOF
//////////////////////////////////////////////////////////////////////
// 
// Filename    : ${packet}.cpp 
// Written By  : Auto-generated for shared server build
// Description : Constructor implementation for vtable generation
// 
//////////////////////////////////////////////////////////////////////

#include "../${packet}.h"

//////////////////////////////////////////////////////////////////////
// Constructor - required for vtable generation
//////////////////////////////////////////////////////////////////////
${packet}::${packet}()
{
}

EOF
        fi
    fi
done

# Special cases: LCPCList and LCServerList and LCWorldList need constructors too
for packet in "LCPCList" "LCServerList" "LCWorldList"; do
    cpp_file="SS/${packet}.cpp"
    if [ -f "$cpp_file" ]; then
        if [ ! -s "$cpp_file" ] || ! grep -q "${packet}::${packet}" "$cpp_file"; then
            echo "Adding constructor to $cpp_file"
            cat > "$cpp_file" << EOF
//////////////////////////////////////////////////////////////////////
// 
// Filename    : ${packet}.cpp 
// Written By  : Auto-generated for shared server build
// Description : Constructor implementation for vtable generation
// 
//////////////////////////////////////////////////////////////////////

#include "../${packet}.h"

//////////////////////////////////////////////////////////////////////
// Constructor - required for vtable generation
//////////////////////////////////////////////////////////////////////
${packet}::${packet}()
{
}

EOF
        fi
    fi
done

echo "✅ Fixed Lpackets/SS constructors"

