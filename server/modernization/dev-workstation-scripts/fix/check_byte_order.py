#!/usr/bin/env python3
# Check byte order interpretation of zone files

import struct
import sys

# Test bytes from the file: 10 00 00 00
test_bytes = bytes([0x10, 0x00, 0x00, 0x00])

print("Testing byte order interpretation:")
print(f"Bytes: {' '.join(f'{b:02x}' for b in test_bytes)}")
print(f"")
print(f"As little-endian uint32 (x86 default): {struct.unpack('<I', test_bytes)[0]}")
print(f"As big-endian uint32: {struct.unpack('>I', test_bytes)[0]}")
print(f"")
print(f"Server reports: 268435456 (0x10000000)")
print(f"This matches big-endian reading OR bytes are stored backwards")
print(f"")
print("The file format might expect:")
print("  - Big-endian byte order, OR")
print("  - Byte-swapped format (last byte first)")

