# Extracting Zone Files from data.tar.gz

## Overview

Zone files (`.smp` and `.ssi`) from the old server have been archived in `data.tar.gz`. This guide explains how to extract and verify them.

---

## Quick Extraction

### Extract Specific Zone Files

```bash
cd DK670_Source/server/dev-workstation
./scripts/extract_zone_files.sh castle_hexserius
```

This script will:
1. Extract `data/castle_hexserius.smp`
2. Extract `data/castle_hexserius.ssi`
3. Verify the files are valid
4. Display file information

---

## Manual Extraction

### Extract Individual Files

```bash
cd DK670_Source/server/dev-workstation

# Extract specific zone files
tar -xzf data.tar.gz data/castle_hexserius.smp data/castle_hexserius.ssi

# Or extract all zone files
tar -xzf data.tar.gz data/
```

### List Files in Archive

```bash
# List all zone files
tar -tzf data.tar.gz | grep '\.smp$'

# Search for specific zone
tar -tzf data.tar.gz | grep -i 'castle_hexserius'
```

---

## File Verification

### SMP File Format

A valid SMP file should:
1. **Start with version header:** Contains "MAP_2000_05_10=" or similar
2. **Be binary format:** Not text/corrupted
3. **Have reasonable size:** Typically 1KB to 1MB

**Check SMP file:**
```bash
# Check file header
hexdump -C data/castle_hexserius.smp | head -3

# Should show: "MAP_2000_05_10=" or similar
```

**Expected output:**
```
00000000  10 00 00 00 3d 4d 41 50  5f 32 30 30 30 5f 30 35  |....=MAP_2000_05|
00000010  5f 31 30 3d ...                                    |_10=...         |
```

### SSI File Format

A valid SSI file should:
1. **Start with 4-byte integer:** Number of sectors (`size`)
2. **Be binary format:** Not text/corrupted
3. **Minimum size:** 4 bytes (if `size = 0`, means no sectors)

**Check SSI file:**
```bash
# Check file content
hexdump -C data/castle_hexserius.ssi

# Should show: 4 bytes (int size) followed by sector data
```

**Expected output for empty SSI (0 sectors):**
```
00000000  00 00 00 00                                       |....|
```

This is **valid** - it means the zone has no static objects/sectors.

**Expected output for SSI with sectors:**
```
00000000  03 00 00 00 01 02 03 04  05 ...                    |....            |
```
- First 4 bytes: `03 00 00 00` = 3 sectors
- Each sector is 5 bytes: `level left top right bottom`

---

## Troubleshooting

### Files Not Found in Archive

```bash
# Search for the zone name
tar -tzf data.tar.gz | grep -i 'hexserius'

# Check backup directories
tar -tzf data.tar.gz | grep -i '20060822MapBackup'
```

### Corrupted Files

If files are corrupted (text mode instead of binary):

1. **Re-extract from tar.gz:**
   ```bash
   tar -xzf data.tar.gz data/castle_hexserius.smp data/castle_hexserius.ssi
   ```

2. **Verify binary format:**
   ```bash
   file data/castle_hexserius.*
   # Should show: "data" not "ASCII text"
   ```

3. **Check file header:**
   ```bash
   hexdump -C data/castle_hexserius.smp | head -3
   # Should show MAP_ header
   ```

### File Size Issues

**SMP file too small (< 100 bytes):**
- File is likely corrupted or incomplete
- Re-extract from tar.gz

**SSI file 0 bytes:**
- File is corrupted
- Should be at least 4 bytes (size field)

**SSI file exactly 4 bytes with all zeros:**
- ✅ **This is VALID** - means 0 sectors (empty zone)

---

## castle_hexserius Files - Verified ✅

**Status:** Files are valid and correctly extracted!

- **`data/castle_hexserius.smp`:** 17,017 bytes
  - ✅ Has correct MAP_2000_05_10= header
  - ✅ Binary format
  - ✅ Valid zone map data

- **`data/castle_hexserius.ssi`:** 4 bytes
  - ✅ Has correct size field (0 sectors)
  - ✅ Binary format
  - ✅ Valid (empty SSI means no static objects)

**The files are ready to use!**

---

## Related Documentation

- [FILE_TYPES.md](../FILE_TYPES.md) - Understanding .smp and .ssi files
- [Server Startup](SERVER_STARTUP_ORDER.md) - Starting the server
- [Troubleshooting Zone Loading](../../reference/) - Zone loading issues

---

**Last Updated:** 2025-12-28

