#!/bin/bash
# Copy Lpackets implementations from LS to SS for shared server build

cd "$(dirname "$0")/dev-workstation/src/Core/Lpackets" || exit 1

packets=(
    "LCCreatePCError"
    "LCCreatePCOK"
    "LCDeletePCError"
    "LCDeletePCOK"
    "LCLoginError"
    "LCQueryResultPlayerID"
    "LCQueryResultCharacterName"
    "LCReconnect"
    "LCRegisterPlayerError"
    "LCRegisterPlayerOK"
    "LGIncomingConnection"
    "LGIncomingConnectionError"
    "LGIncomingConnectionOK"
    "LGKickCharacter"
)

for packet in "${packets[@]}"; do
    if [ -f "LS/${packet}.cpp" ] && [ -f "SS/${packet}.cpp" ]; then
        echo "Copying ${packet}.cpp from LS to SS"
        cp "LS/${packet}.cpp" "SS/${packet}.cpp"
    fi
done

echo "✅ Copied Lpackets implementations from LS to SS"

