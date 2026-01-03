#!/usr/bin/env python3
import struct
import os
import sys

DATA_DIR = "/mnt/c/games/DarkEdenv670/server/dev-workstation/data"

test_files = ['castle_pentanus.smp', 'castle_hexserius.smp', 'adam_new_e.smp', 'castle_octavus.smp']

print("Testing zone file byte order:")
print("")

for fname in test_files:
    filepath = os.path.join(DATA_DIR, fname)
    if not os.path.exists(filepath):
        print(f"{fname}: File not found")
        continue
    
    with open(filepath, 'rb') as f:
        bytes_data = f.read(4)
    
    le_val = struct.unpack('<I', bytes_data)[0]
    be_val = struct.unpack('>I', bytes_data)[0]
    
    print(f"{fname}:")
    print(f"  Bytes: {' '.join(f'{b:02x}' for b in bytes_data)}")
    print(f"  Little-endian: {le_val} ({'Valid' if 1 <= le_val <= 127 else 'Invalid'})")
    print(f"  Big-endian: {be_val} ({'Valid' if 1 <= be_val <= 127 else 'Invalid'})")
    print(f"  Server reports error: 268435456 (0x10000000)")
    
    # If LE gives valid but server reports BE value, file might need byte swap
    if 1 <= be_val <= 127 and le_val != be_val:
        print(f"  → File appears to be big-endian format")
        # Fix by swapping to little-endian
        fixed_bytes = struct.pack('<I', be_val)
        print(f"  → Would fix by writing: {' '.join(f'{b:02x}' for b in fixed_bytes)}")
    
    print("")

