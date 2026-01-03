#!/bin/bash
# Fix ALL remaining errors by copying base files

cd dev-workstation/src/Core/Gpackets/LS

# Get all files with errors
ERROR_FILES="GCGlobalChat GCHPRecoveryEndToSelf GCHPRecoveryEndToOthers GCMakeItemFail GCMakeItemOK GCMove GCMoveError GCMoveOK GCNicknameList GCOthersInventoryItemList GCRequestInfo GCUpdateInfo"

for f in $ERROR_FILES; do
    if [ -f "../${f}.cpp" ]; then
        cp "../${f}.cpp" "${f}.cpp"
        sed -i 's|^#include "GC|#include "../GC|g' "${f}.cpp"
        echo "Fixed: $f"
    elif [ -f "${f}.cpp" ]; then
        # Remove implicit constructor if it exists
        sed -i '/^[[:space:]]*'"${f}"'::'"${f}"'()/,/^[[:space:]]*}[[:space:]]*$/d' "${f}.cpp"
        echo "Removed implicit constructor: $f"
    fi
done

echo "Done!"

