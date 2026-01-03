#!/bin/bash
# Script to fix include paths in GS directory after copying from base
# Base files use: #include "X.h"
# GS files need: #include "../X.h" or "../../Core/X.h" depending on location

GS_DIR="dev-workstation/src/Core/Gpackets/GS"

echo "Fixing include paths in GS directory..."
echo ""

cd "$GS_DIR" || exit 1

# Fix common include patterns
# 1. Core headers that need ../../ (from GS directory, Core is ../../)
find . -name "*.cpp" -type f -exec sed -i \
    -e 's|#include "../Assert\.h"|#include "../../Assert.h"|g' \
    -e 's|#include "../SocketEncryptInputStream\.h"|#include "../../SocketEncryptInputStream.h"|g' \
    -e 's|#include "../SocketEncryptOutputStream\.h"|#include "../../SocketEncryptOutputStream.h"|g' \
    -e 's|#include "../SocketInputStream\.h"|#include "../../SocketInputStream.h"|g' \
    -e 's|#include "../SocketOutputStream\.h"|#include "../../SocketOutputStream.h"|g' \
    -e 's|#include "../Types\.h"|#include "../../Types.h"|g' \
    -e 's|#include "../Exception\.h"|#include "../../Exception.h"|g' \
    -e 's|#include "../RaceWarInfo\.h"|#include "../../RaceWarInfo.h"|g' \
    -e 's|#include "../LevelWarInfo\.h"|#include "../../LevelWarInfo.h"|g' \
    -e 's|#include "../GuildWarInfo\.h"|#include "../../GuildWarInfo.h"|g' \
    -e 's|#include "../Player\.h"|#include "../../Player.h"|g' \
    -e 's|#include "../PCSlayerInfo2\.h"|#include "../../PCSlayerInfo2.h"|g' \
    -e 's|#include "../PCVampireInfo2\.h"|#include "../../PCVampireInfo2.h"|g' \
    -e 's|#include "../PCOustersInfo2\.h"|#include "../../PCOustersInfo2.h"|g' \
    -e 's|#include "../PCSlayerInfo3\.h"|#include "../../PCSlayerInfo3.h"|g' \
    -e 's|#include "../PCVampireInfo3\.h"|#include "../../PCVampireInfo3.h"|g' \
    -e 's|#include "../PCOustersInfo3\.h"|#include "../../PCOustersInfo3.h"|g' \
    -e 's|#include "../PCSlayerInfo\.h"|#include "../../PCSlayerInfo.h"|g' \
    -e 's|#include "../PCVampireInfo\.h"|#include "../../PCVampireInfo.h"|g' \
    -e 's|#include "../PCOustersInfo\.h"|#include "../../PCOustersInfo.h"|g' \
    -e 's|#include "../Properties\.h"|#include "../../Properties.h"|g' \
    {} \;

# 3. Fix packet headers (GC, GG, GS, GL, GM) - these should be ../X.h
# But only if they're in Gpackets directory
find . -name "*.cpp" -type f -exec sed -i \
    -e 's|#include "\(GC[^"]*\.h\)"|#include "../\1"|g' \
    -e 's|#include "\(GG[^"]*\.h\)"|#include "../\1"|g' \
    -e 's|#include "\(GS[^"]*\.h\)"|#include "../\1"|g' \
    -e 's|#include "\(GL[^"]*\.h\)"|#include "../\1"|g' \
    -e 's|#include "\(GM[^"]*\.h\)"|#include "../\1"|g' \
    {} \;

echo "Done fixing include paths!"
echo ""

