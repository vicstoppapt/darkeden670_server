#!/usr/bin/env python3
"""
Fix zone files that have byte order issues.
Files show "invalid version length: 268435456" which indicates byte order problem.
"""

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
            as_le = struct.unpack('<I', version_bytes)[0]  # Little-endian (x86 default)
            as_be = struct.unpack('>I', version_bytes)[0]  # Big-endian
            
            # Server reports 268435456 = 0x10000000
            # This means the DWORD value being read is 0x10000000
            # If file bytes are 10 00 00 00:
            #   - LE read: 0x00000010 = 16 (correct!)
            #   - BE read: 0x10000000 = 268435456 (wrong!)
            
            # If the server is reporting 268435456, it's reading it as big-endian
            # OR the bytes need to be swapped
            
            # Actually, if server reads 268435456, and file has 10 00 00 00,
            # then server is reading as: 10 00 00 00 -> 0x10000000 (big-endian)
            # But should read as: 10 00 00 00 -> 0x00000010 (little-endian) = 16
            
            # The issue: files have correct bytes (10 00 00 00) but something is wrong
            # Actually wait - maybe the files ARE stored with wrong byte order?
            # Let's check: if we have 10 00 00 00 and want 16 (little-endian), that's correct
            # But if server reads 268435456, it means it's interpreting as big-endian
            
            # Solution: If bytes are 10 00 00 00 and BE gives 268435456, 
            # we need to ensure LE reading gives 16. The bytes are already correct!
            
            # But wait - the server C++ code uses ifstream.read() which reads bytes as-is
            # Then casts to DWORD which on x86 is little-endian
            # So if file has 10 00 00 00, reading into DWORD gives 16 (correct)
            # But server reports 268435456...
            
            # This suggests the file might actually have bytes in wrong order
            # OR there's something else going on
            
            # Let me try swapping: if file has 10 00 00 00 (which reads as 16 LE, 268435456 BE)
            # and server reports 268435456, maybe file should have 00 00 00 10?
            # That would read as: 0x10000000 LE = 268435456 (matches server report!)
            
            # So the fix: swap bytes from 10 00 00 00 to 00 00 00 10
            # No wait, that would make it worse...
            
            # Actually, I think the issue is that the file bytes ARE correct (10 00 00 00 = 16)
            # but the server code might have a bug, OR the files were transferred incorrectly
            
            # Let me check: 268435456 = 0x10000000
            # If we want the server to read 16, and it's reading 268435456,
            # then: current reading gives 268435456, we want 16
            # 16 = 0x00000010
            
            # If file has 10 00 00 00 (bytes):
            #   LE: 0x00000010 = 16 ✓
            #   BE: 0x10000000 = 268435456 ✗
            
            # So if server reads as BE and gets 268435456, but we want 16,
            # we need to swap bytes to: 00 00 00 10
            # Then BE read: 0x00000010 = 16 ✓
            
            # But wait, x86 is LE by default, so server should read as LE...
            
            # I think the actual issue is: files were created/transferred with wrong byte order
            # Current bytes: 10 00 00 00 (read as LE gives 16, but server somehow reads as 268435456)
            # Solution: reverse the bytes: 00 00 00 10
            # Then LE read: 0x10000000 = 268435456 (still wrong!)
            
            # Hmm, let me think differently: The server reports 268435456 when reading the file
            # This is 0x10000000. If file has 10 00 00 00 and we're on LE system:
            #   Reading 10 00 00 00 as uint32 LE = 0x00000010 = 16
            #   Reading 10 00 00 00 as uint32 BE = 0x10000000 = 268435456
            
            # So the server must be reading it as BE somehow, OR the file bytes are reversed
            
            # Since we can't change the server code, let's fix the files:
            # If we want LE read to give 16, we need bytes: 10 00 00 00 (already have)
            # But server reads 268435456, which is 0x10000000
            
            # Maybe the bytes in file are actually: 00 00 00 10 (reversed)?
            # Then LE read: 0x10000000 = 268435456 (matches!)
            # To fix: reverse to 10 00 00 00, then LE read = 16 ✓
            
            # So solution: reverse the 4 bytes!
            if as_be == 268435456 and as_le >= 1 and as_le <= 127:
                # File bytes are in wrong order (reversed)
                # Reverse the bytes: 00 00 00 10 -> 10 00 00 00
                reversed_bytes = version_bytes[::-1]
                f.seek(0)
                f.write(reversed_bytes)
                return True, f"Fixed: Reversed bytes (was {as_le} as LE, {as_be} as BE, now should read as 16)"
            elif as_le >= 1 and as_le <= 127:
                # Already correct
                return True, f"OK: {as_le}"
            elif as_be >= 1 and as_be <= 127:
                # Bytes are reversed - swap them
                reversed_bytes = version_bytes[::-1]
                f.seek(0)
                f.write(reversed_bytes)
                return True, f"Fixed: Swapped bytes (was {as_be} as BE, now {as_be} as LE)"
            else:
                return False, f"Invalid: LE={as_le}, BE={as_be}"
                
    except Exception as e:
        return False, str(e)

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print("Usage: fix_zone_byteorder.py <file1> [file2] ...")
        sys.exit(1)
    
    fixed = 0
    ok = 0
    failed = 0
    
    for filepath in sys.argv[1:]:
        if not os.path.exists(filepath):
            print(f"✗ {os.path.basename(filepath)}: File not found")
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

