#!/bin/bash
# Fix all CL* files in GS directory to use correct include paths

CPACKETS_GS_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/src/Core/Cpackets/GS"

cd "$CPACKETS_GS_DIR" || exit 1

echo "Fixing all CL* files in GS directory..."
echo ""

# Fix CL* files to use ../LS/ or ../ for headers
CL_FILES=(
    "CLLogin.cpp" "CLLoginHandler.cpp"
    "CLCreatePC.cpp" "CLCreatePCHandler.cpp"
    "CLDeletePC.cpp" "CLDeletePCHandler.cpp"
    "CLGetPCList.cpp" "CLGetPCListHandler.cpp"
    "CLAgreement.cpp" "CLAgreementHandler.cpp"
    "CLChangeServer.cpp" "CLChangeServerHandler.cpp"
    "CLGetServerList.cpp" "CLGetServerListHandler.cpp"
    "CLGetWorldList.cpp" "CLGetWorldListHandler.cpp"
    "CLSelectPC.cpp" "CLSelectPCHandler.cpp"
    "CLSelectServer.cpp" "CLSelectServerHandler.cpp"
    "CLSelectWorld.cpp" "CLSelectWorldHandler.cpp"
    "CLVersionCheck.cpp" "CLVersionCheckHandler.cpp"
)

for file in "${CL_FILES[@]}"; do
    if [ -f "$file" ]; then
        # Fix gameserver/CL*.h to ../LS/CL*.h or ../CL*.h
        sed -i 's|#include "\.\./\.\./\.\./server/gameserver/\(CL[A-Z][a-zA-Z]*\.h\)"|#include "../LS/\1"|g' "$file"
        sed -i 's|#include "\.\./\.\./\.\./server/gameserver/\(CL[A-Z][a-zA-Z]*\.h\)"|#include "../\1"|g' "$file"
        echo "  Fixed $file"
    fi
done

echo ""
echo "Done fixing CL* files!"

