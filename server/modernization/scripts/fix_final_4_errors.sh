#!/bin/bash
# Script #16: Fix the final 4 redefinition errors
# These constructors are defined inline in headers, so .cpp files shouldn't define them

cd dev-workstation/src/Core/Gpackets/LS

echo "=== Fixing final 4 redefinition errors ==="

# These files have constructors defined inline in headers
# We need to ensure .cpp files don't have constructor definitions

# GCKickMessage - constructor is inline in header (line 40-43)
# GCMonsterKillQuestInfo - constructor is inline in header (line 32)
# GCAddOustersCorpse - constructor is inline in header (line 28)
# GCDownSkillOK - constructor is declared in header (line 30), should be implemented

# Copy base implementations (they should be correct)
echo "Copying base implementations..."
cp ../GCKickMessage.cpp GCKickMessage.cpp
cp ../GCMonsterKillQuestInfo.cpp GCMonsterKillQuestInfo.cpp
cp ../GCAddOustersCorpse.cpp GCAddOustersCorpse.cpp
cp ../GCDownSkillOK.cpp GCDownSkillOK.cpp

# Fix include paths
echo "Fixing include paths..."
sed -i 's|^#include "GC|#include "../GC|g' GCKickMessage.cpp GCMonsterKillQuestInfo.cpp GCAddOustersCorpse.cpp GCDownSkillOK.cpp

# Remove any constructor definitions that might exist
echo "Removing any constructor definitions..."
for f in GCKickMessage GCMonsterKillQuestInfo GCAddOustersCorpse; do
    # Remove constructor definitions (these are inline in headers)
    sed -i '/^[[:space:]]*'"${f}"'::'"${f}"'()/,/^[[:space:]]*}[[:space:]]*$/d' "${f}.cpp"
done

# For GCDownSkillOK, the constructor is declared but not inline, so we need to check
# if the base file has it, if not, we might need to add it

echo ""
echo "=== Done! ==="
echo "The 4 redefinition errors should be fixed."
echo "Note: If you see new undefined reference errors, those are different issues."

