#!/usr/bin/env python3
import struct
import os

base_path = "/mnt/c/games/darkedenv670/dk670_source/server/dev-workstation/data"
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

print("Checking SMP files...")
print()

for filename in files:
    filepath = f"{base_path}/{filename}"
    if not os.path.exists(filepath):
        print(f"{filename}: FILE NOT FOUND")
        continue
        
    with open(filepath, 'rb') as f:
        bytes_data = f.read(4)
        if len(bytes_data) < 4:
            print(f"{filename}: FILE TOO SHORT")
            continue
            
        le_val = struct.unpack('<I', bytes_data)[0]
        be_val = struct.unpack('>I', bytes_data)[0]
        
        print(f"{filename}:")
        print(f"  Bytes (hex): {bytes_data.hex()}")
        print(f"  Bytes (raw): {repr(bytes_data)}")
        print(f"  Little-endian: {le_val}")
        print(f"  Big-endian: {be_val}")
        print(f"  Status: {'OK' if 1 <= le_val <= 127 else 'BAD'}")
        print()

