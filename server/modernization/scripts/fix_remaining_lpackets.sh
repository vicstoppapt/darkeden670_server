#!/bin/bash
# Fix remaining Lpackets issues for shared server build

cd "$(dirname "$0")/dev-workstation/src/Core/Lpackets" || exit 1

# Create empty files for classes without explicit constructors
echo '#include "../LCShowWebPage.h"' > SS/LCShowWebPage.cpp
echo '#include "../LCSelectWorldError.h"' > SS/LCSelectWorldError.cpp

# Copy all handler implementations from LS to SS
for h in LCCreatePCError LCCreatePCOK LCDeletePCError LCDeletePCOK LCLoginError LCLoginOK LCQueryResultPlayerID LCQueryResultCharacterName LCReconnect LCRegisterPlayerError LCRegisterPlayerOK LCSelectPCError LCVersionCheckError LCVersionCheckOK LGIncomingConnection LGIncomingConnectionError LGIncomingConnectionOK LGKickCharacter LCPCList LCServerList LCWorldList; do
    if [ -f "LS/${h}Handler.cpp" ]; then
        cp "LS/${h}Handler.cpp" "SS/${h}Handler.cpp"
        echo "Copied ${h}Handler.cpp"
    fi
done

echo "✅ Fixed remaining Lpackets issues"

