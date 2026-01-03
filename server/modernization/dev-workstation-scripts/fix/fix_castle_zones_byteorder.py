#!/usr/bin/env python3
"""
Fix byte order for castle_pentanus.smp and castle_hexserius.smp files.
The first 4 bytes (version length) are stored incorrectly.
"""

import struct
import sys

def fix_smp_file(filepath):
    """Fix the first 4 bytes (version length DWORD) byte order"""
    try:
        with open(filepath, 'r+b') as f:
            # Read first 4 bytes
            version_bytes = f.read(4)
            if len(version_bytes) != 4:
                return False, "File too short"
            
            # Check current interpretation
            # Bytes are: [b0, b1, b2, b3]
            # Little-endian: b0 | (b1 << 8) | (b2 << 16) | (b3 << 24)
            # Big-endian: (b0 << 24) | (b1 << 16) | (b2 << 8) | b3
            as_le = struct.unpack('<I', version_bytes)[0]  # Little-endian
            as_be = struct.unpack('>I', version_bytes)[0]  # Big-endian
            
            print(f"  Current bytes: {' '.join(f'{b:02x}' for b in version_bytes)}")
            print(f"  As little-endian: {as_le}")
            print(f"  As big-endian: {as_be}")
            
            # The file should have versionLen = 16
            # Bytes [00 00 00 10] should read as LE=16, BE=268435456
            # If LE is 268435456, the bytes are swapped
            # If BE is 16, the bytes are correct for LE reading but server might be reading as BE
            
            # If LE gives us 16, bytes are correct
            if as_le == 16 and 1 <= as_le <= 127:
                return True, f"Already correct (LE={as_le}, BE={as_be})"
            
            # If BE gives us 16, bytes are swapped (server expects LE)
            # Bytes are: 10 00 00 00 (BE=16) but need: 00 00 00 10 (LE=16)
            if as_be == 16 and 1 <= as_be <= 127:
                # Write 16 as little-endian: 00 00 00 10
                corrected = struct.pack('<I', 16)
                f.seek(0)
                f.write(corrected)
                return True, f"Fixed: corrected byte order (was BE={as_be} format, now LE=16)"
            
            # If LE gives us 268435456 (0x10000000), bytes are: 00 00 00 10 but interpreted wrong
            # This means bytes are 00 00 00 10 which is correct, but being read wrong
            # Actually wait - if bytes are 00 00 00 10:
            #   LE reads: 0x00000010 = 16 ✓
            #   BE reads: 0x10000000 = 268435456 ✗
            # So if LE=268435456, bytes must be 10 00 00 00
            if as_le == 268435456:
                # Bytes are 10 00 00 00, need to swap to 00 00 00 10
                corrected = struct.pack('<I', 16)  # This will write 00 00 00 10
                f.seek(0)
                f.write(corrected)
                return True, f"Fixed: swapped bytes (was 10 00 00 00, now 00 00 00 10 = LE=16)"
            
            return False, f"Unexpected values: LE={as_le}, BE={as_be}"
            
    except Exception as e:
        return False, str(e)

if __name__ == '__main__':
    base_path = "/mnt/c/games/darkedenv670/dk670_source/server/dev-workstation/data"
    files = [
        "castle_pentanus.smp",
        "castle_hexserius.smp"
    ]
    
    print("Fixing byte order for castle zone files...")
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
                    print(f"  {msg}")
                    ok += 1
            else:
                print(f"  ✗ {msg}")
                failed += 1
        except Exception as e:
            print(f"  ✗ Error: {e}")
            failed += 1
        print()
    
    print(f"Summary: Fixed={fixed}, OK={ok}, Failed={failed}")
    sys.exit(0 if failed == 0 else 1)

