#!/usr/bin/env python3
"""
Fix byte order for all SMP files that have incorrect version length.
The first 4 bytes (version length) are stored incorrectly in some files.
"""

import struct
import sys
import os

def fix_smp_file(filepath):
    """Fix the first 4 bytes (version length DWORD) byte order"""
    try:
        if not os.path.exists(filepath):
            return False, "File does not exist"
            
        with open(filepath, 'r+b') as f:
            # Read first 4 bytes
            version_bytes = f.read(4)
            if len(version_bytes) != 4:
                return False, "File too short"
            
            # Check current interpretation
            as_le = struct.unpack('<I', version_bytes)[0]  # Little-endian
            as_be = struct.unpack('>I', version_bytes)[0]  # Big-endian
            
            # The file should have versionLen = 16 (most common)
            # Valid range is 1-127
            
            # If LE gives us a valid value (1-127), bytes are correct
            if 1 <= as_le <= 127:
                return True, f"Already correct (LE={as_le})"
            
            # If BE gives us a valid value (1-127), bytes are swapped
            if 1 <= as_be <= 127:
                # Write the value as little-endian
                corrected = struct.pack('<I', as_be)
                f.seek(0)
                f.write(corrected)
                return True, f"Fixed: corrected byte order (was BE={as_be}, now LE={as_be})"
            
            # Check for the specific error value we're seeing: 5782988320908
            # This is likely 0x5400000004C in hex, but truncated
            # If we see a huge number, try to detect and fix
            if as_le > 127 or as_be > 127:
                # Try common version lengths: 16 is most common
                for common_len in [16, 15, 14, 13, 12, 10, 8]:
                    if as_be == common_len or (as_be == 0 and as_le > 1000000):
                        corrected = struct.pack('<I', common_len)
                        f.seek(0)
                        f.write(corrected)
                        return True, f"Fixed: set to LE={common_len} (was LE={as_le}, BE={as_be})"
                
                # If we can't determine, check if swapping helps
                if as_be < as_le and 1 <= as_be <= 127:
                    corrected = struct.pack('<I', as_be)
                    f.seek(0)
                    f.write(corrected)
                    return True, f"Fixed: swapped (was LE={as_le}, BE={as_be}, now LE={as_be})"
            
            return False, f"Unexpected values: LE={as_le}, BE={as_be}"
            
    except Exception as e:
        return False, str(e)

if __name__ == '__main__':
    base_path = "/mnt/c/games/darkedenv670/dk670_source/server/dev-workstation/data"
    
    # Files reported in the error
    files = [
        "tiffauges1f_hiddenzone.smp",
        "tiffauges2f_current.smp",
        "tiffauges2f_past.smp",
        "bloody_cave.smp",
        "manastic_tower.smp",
        "examination_room.smp",
        "agony_of_room.smp",
        "dark_room.smp",
        "hilldegart_room.smp",
    ]
    
    print("Fixing byte order for problematic SMP files...")
    print()
    
    fixed = 0
    ok = 0
    failed = 0
    
    for filename in files:
        filepath = f"{base_path}/{filename}"
        print(f"Checking {filename}:")
        
        try:
            success, msg = fix_smp_file(filepath)
            if success:
                if "Fixed:" in msg:
                    print(f"  ✓ {msg}")
                    fixed += 1
                else:
                    print(f"  ✓ {msg}")
                    ok += 1
            else:
                print(f"  ✗ {msg}")
                failed += 1
        except Exception as e:
            print(f"  ✗ Error: {e}")
            failed += 1
        print()
    
    print(f"Summary: Fixed={fixed}, Already OK={ok}, Failed={failed}")
    sys.exit(0 if failed == 0 else 1)

