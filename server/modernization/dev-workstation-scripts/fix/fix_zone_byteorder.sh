#!/bin/bash
# Script to fix zone files that have byte order issues
# Some files appear to be stored in wrong byte order (big-endian vs little-endian)

DATA_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data"
PYTHON_FIX_SCRIPT="/tmp/fix_byteorder.py"

echo "=========================================="
echo "Fixing Zone File Byte Order Issues"
echo "=========================================="
echo ""

# Create Python script to fix byte order
cat > "$PYTHON_FIX_SCRIPT" << 'PYEOF'
#!/usr/bin/env python3
import struct
import sys
import os

def fix_zone_file(filepath):
    """Fix byte order for zone file version length field"""
    try:
        with open(filepath, 'r+b') as f:
            # Read first 4 bytes (version length DWORD)
            version_bytes = f.read(4)
            if len(version_bytes) != 4:
                return False, "File too short"
            
            # Check current interpretation
            as_le = struct.unpack('<I', version_bytes)[0]  # Little-endian
            as_be = struct.unpack('>I', version_bytes)[0]  # Big-endian
            
            # If little-endian reading gives invalid value (>127) but big-endian gives valid (1-127)
            # then we need to swap the bytes
            if as_be >= 1 and as_be <= 127 and (as_le > 127 or as_le == 0):
                # File is stored as big-endian but should be little-endian
                # Swap the bytes
                swapped = struct.pack('<I', as_be)
                f.seek(0)
                f.write(swapped)
                return True, f"Fixed: {as_be} (was read as {as_le})"
            elif as_le >= 1 and as_le <= 127:
                # Already correct
                return True, f"OK: {as_le}"
            else:
                return False, f"Invalid: LE={as_le}, BE={as_be}"
    except Exception as e:
        return False, str(e)

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print("Usage: fix_byteorder.py <file1> [file2] ...")
        sys.exit(1)
    
    fixed = 0
    ok = 0
    failed = 0
    
    for filepath in sys.argv[1:]:
        if not os.path.exists(filepath):
            print(f"✗ {filepath}: File not found")
            failed += 1
            continue
        
        success, msg = fix_zone_file(filepath)
        if success:
            if "Fixed:" in msg:
                print(f"✓ {os.path.basename(filepath)}: {msg}")
                fixed += 1
            else:
                print(f"  {os.path.basename(filepath)}: {msg}")
                ok += 1
        else:
            print(f"✗ {os.path.basename(filepath)}: {msg}")
            failed += 1
    
    print(f"\nSummary: Fixed={fixed}, OK={ok}, Failed={failed}")
    sys.exit(0 if failed == 0 else 1)
PYEOF

chmod +x "$PYTHON_FIX_SCRIPT"

echo "Finding corrupted zone files..."
CORRUPTED_FILES=$(cd "$DATA_DIR" && for f in *.smp; do
    if [ -f "$f" ]; then
        VERSION_HEX=$(xxd -p -l 4 "$f" | head -1)
        VERSION_BE=$(printf "%d" "0x$VERSION_HEX" 2>/dev/null)
        if [ "$VERSION_BE" -ge 1 ] && [ "$VERSION_BE" -le 127 ] 2>/dev/null; then
            # Check if it would be invalid as little-endian
            BYTE0=$(echo "$VERSION_HEX" | cut -c1-2)
            BYTE1=$(echo "$VERSION_HEX" | cut -c3-4)
            BYTE2=$(echo "$VERSION_HEX" | cut -c5-6)
            BYTE3=$(echo "$VERSION_HEX" | cut -c7-8)
            VERSION_LE_HEX="${BYTE0}${BYTE1}${BYTE2}${BYTE3}"
            # Try swapping bytes for LE interpretation
            VERSION_LE=$(printf "%d" "0x${BYTE0}" 2>/dev/null)
            if [ "$VERSION_LE" -gt 127 ] 2>/dev/null; then
                echo "$f"
            fi
        fi
    fi
done)

if [ -z "$CORRUPTED_FILES" ]; then
    echo "No corrupted files found (or all files are OK)"
else
    echo "Found potentially corrupted files. Fixing..."
    echo ""
    
    cd "$DATA_DIR"
    python3 "$PYTHON_FIX_SCRIPT" $(echo "$CORRUPTED_FILES" | head -20)
    
    echo ""
    echo "Testing fixed files..."
    for f in $CORRUPTED_FILES; do
        if [ -f "$f" ]; then
            VERSION_HEX=$(xxd -p -l 4 "$f" | head -1)
            BYTE0=$(echo "$VERSION_HEX" | cut -c1-2)
            VERSION_LE=$(printf "%d" "0x${BYTE0}" 2>/dev/null)
            if [ "$VERSION_LE" -ge 1 ] && [ "$VERSION_LE" -le 127 ] 2>/dev/null; then
                echo "  ✓ $f: Now valid (version=$VERSION_LE)"
            fi
        fi
    done
fi

rm -f "$PYTHON_FIX_SCRIPT"

echo ""
echo "=========================================="
echo "Byte Order Fix Complete!"
echo "=========================================="
echo ""
echo "Note: This fix swaps the first 4 bytes if they're in wrong byte order."
echo "If files are still corrupted, you may need to get fresh files from your original source."
echo ""

