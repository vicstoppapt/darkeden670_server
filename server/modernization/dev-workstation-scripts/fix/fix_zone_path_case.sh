#!/bin/bash
# Fix zone file path case sensitivity issue
# The server converts HomePath to lowercase, so we need to ensure the config uses lowercase

CONF_FILE="/mnt/c/games/DarkEdenv670/server/dev-workstation/conf/gameserver.conf"

echo "=========================================="
echo "Fixing Zone Path Case Sensitivity"
echo "=========================================="
echo ""

# Check current HomePath
CURRENT_PATH=$(grep -E "^HomePath\s*:" "$CONF_FILE" | awk '{print $3}')
echo "Current HomePath: $CURRENT_PATH"
echo ""

# Convert to lowercase
LOWERCASE_PATH=$(echo "$CURRENT_PATH" | tr '[:upper:]' '[:lower:]')
echo "Lowercase path: $LOWERCASE_PATH"
echo ""

# Check if lowercase path exists
if [ ! -d "$LOWERCASE_PATH" ]; then
    echo "ERROR: Lowercase path does not exist: $LOWERCASE_PATH"
    echo "Creating symlink or checking case..."
    
    # Try to find the actual case
    ACTUAL_PATH=$(find /mnt/c/games -maxdepth 2 -type d -iname "darkedenv670" 2>/dev/null | head -1)
    if [ -n "$ACTUAL_PATH" ]; then
        echo "Found actual path: $ACTUAL_PATH"
        # Get the rest of the path
        REST_PATH="/server/dev-workstation"
        ACTUAL_FULL="$ACTUAL_PATH$REST_PATH"
        if [ -d "$ACTUAL_FULL" ]; then
            echo "Actual full path exists: $ACTUAL_FULL"
            echo "Updating config to use actual path..."
            sed -i "s|^HomePath\s*:.*|HomePath : $ACTUAL_FULL|" "$CONF_FILE"
            echo "✓ Config updated to: $ACTUAL_FULL"
        fi
    fi
else
    echo "✓ Lowercase path exists"
    echo ""
    echo "Updating config to use lowercase path..."
    sed -i "s|^HomePath\s*:.*|HomePath : $LOWERCASE_PATH|" "$CONF_FILE"
    echo "✓ Config updated to lowercase path"
fi

echo ""
echo "=========================================="
echo "Verification:"
echo "=========================================="
NEW_PATH=$(grep -E "^HomePath\s*:" "$CONF_FILE" | awk '{print $3}')
echo "New HomePath: $NEW_PATH"
echo ""

# Verify zone files exist at this path
if [ -f "$NEW_PATH/data/castle_pentanus.smp" ] && [ -f "$NEW_PATH/data/castle_pentanus.ssi" ]; then
    echo "✓ Zone files exist at new path"
    echo "  - castle_pentanus.smp: $(stat -c%s "$NEW_PATH/data/castle_pentanus.smp") bytes"
    echo "  - castle_pentanus.ssi: $(stat -c%s "$NEW_PATH/data/castle_pentanus.ssi") bytes"
else
    echo "✗ Zone files NOT found at: $NEW_PATH/data/"
fi

if [ -f "$NEW_PATH/data/castle_hexserius.smp" ] && [ -f "$NEW_PATH/data/castle_hexserius.ssi" ]; then
    echo "✓ Zone files exist for 1206"
    echo "  - castle_hexserius.smp: $(stat -c%s "$NEW_PATH/data/castle_hexserius.smp") bytes"
    echo "  - castle_hexserius.ssi: $(stat -c%s "$NEW_PATH/data/castle_hexserius.ssi") bytes"
else
    echo "✗ Zone 1206 files NOT found at: $NEW_PATH/data/"
fi

echo ""
echo "=========================================="
echo "Fix Complete!"
echo "=========================================="
echo ""
echo "Next step: Restart the gameserver to use the new path."

