#!/bin/bash
# Test zone files directly to see if they can be read

PROJECT_ROOT="/mnt/c/games/DarkEdenv670/server/dev-workstation"
DATA_DIR="$PROJECT_ROOT/data"

echo "=========================================="
echo "Testing Zone Files for 1205 and 1206"
echo "=========================================="
echo ""

test_zone_file() {
    local file=$1
    local zone_id=$2
    local fullpath="$DATA_DIR/$file"
    
    echo "Testing Zone $zone_id - $file:"
    echo "  Path: $fullpath"
    
    if [ ! -f "$fullpath" ]; then
        echo "  ✗ File does not exist!"
        return 1
    fi
    
    local size=$(stat -c%s "$fullpath" 2>/dev/null)
    echo "  ✓ File exists ($size bytes)"
    
    if [ ! -r "$fullpath" ]; then
        echo "  ✗ File is not readable!"
        return 1
    fi
    
    echo "  ✓ File is readable"
    
    # Check if file has valid header (first 4 bytes should be version length DWORD)
    if [ "$size" -lt 4 ]; then
        echo "  ✗ File too small (< 4 bytes)"
        return 1
    fi
    
    # Read first 4 bytes (version length) - should be a small value (1-127)
    local version_len=$(od -An -t u1 -N 4 "$fullpath" 2>/dev/null | awk '{print $1}')
    
    if [ -z "$version_len" ]; then
        echo "  ⚠️  Could not read file header"
    elif [ "$version_len" -gt 127 ] || [ "$version_len" -eq 0 ]; then
        echo "  ✗ Invalid version length: $version_len (should be 1-127)"
        return 1
    else
        echo "  ✓ Version length looks valid: $version_len"
    fi
    
    return 0
}

echo "Zone 1205 (castle_pentanus):"
test_zone_file "castle_pentanus.smp" 1205
SMP_1205_OK=$?
echo ""
test_zone_file "castle_pentanus.ssi" 1205
SSI_1205_OK=$?

echo ""
echo "Zone 1206 (castle_hexserius):"
test_zone_file "castle_hexserius.smp" 1206
SMP_1206_OK=$?
echo ""
test_zone_file "castle_hexserius.ssi" 1206
SSI_1206_OK=$?

echo ""
echo "=========================================="
if [ $SMP_1205_OK -eq 0 ] && [ $SSI_1205_OK -eq 0 ] && [ $SMP_1206_OK -eq 0 ] && [ $SSI_1206_OK -eq 0 ]; then
    echo "✓ All zone files are valid!"
    echo ""
    echo "If zones still don't load, the issue is likely:"
    echo "  1. Server needs a clean restart (kill all processes first)"
    echo "  2. Database connection issue"
    echo "  3. ZoneGroupID 2 not being loaded for some reason"
else
    echo "✗ Some zone files have issues"
fi
echo "=========================================="

