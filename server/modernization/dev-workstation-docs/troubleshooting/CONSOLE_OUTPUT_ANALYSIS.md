# Console Output Analysis - Server Startup Issues

This document analyzes the console output from manually starting the gameserver and identifies all critical issues.

## Issues Identified

### 1. Missing VolumeType Column (CRITICAL - ~80+ tables)

**Error Pattern:**
```
Stmt::EQ real Query Error : Unknown column 'VolumeType' in 'field list'
virtual void [TableName]InfoManager::load() : SQLQueryException : Unknown column 'VolumeType' in 'field list'
```

**Impact:** Prevents loading of item definitions from database, affecting:
- All armor/equipment tables (Ousters, Slayer, Vampire)
- Weapon tables
- Item tables (potions, consumables, etc.)
- Special item tables

**Solution:** Run `./scripts/fix/fix_volumetype_column.sh` to add the missing column.

**Documentation:** See `SCHEMA_MISMATCH_VOLUMETYPE.md`

---

### 2. Missing Zone Files (.smp files)

**Error Pattern:**
```
[ERROR] file does not exist : /mnt/c/games/darkedenv670/dk670_source/server/dev-workstation/data/[zone_name].smp
```

**Affected Zones (partial list):**
- `rodin_ne.smp`
- `rodin_se.smp`
- `rodin_sw.smp`
- `rodin_nw.smp`
- `limbo_lair_ne.smp` (and other limbo_lair variants)
- Many more...

**Impact:** Zones with missing `.smp` files are skipped during initialization. Items/NPCs in these zones will not be accessible.

**Solution:**
1. Verify all zone files are present in the `data/` directory
2. Check file paths match exactly (case-sensitive on Linux)
3. Re-extract `data.tar.gz` if files are missing
4. Copy missing files from original VM server

**Note:** The server gracefully handles missing zone files by skipping them (logged in `zoneLoadError.txt`).

---

### 3. Corrupted Zone Files (.smp files)

**Error Pattern:**
```
[ERROR] Invalid version length in SMP file: [large_number] (file: [path])
```

**Affected Zones:**
- `castle_pentanus.smp` - Invalid version length: 5782988320908W
- `castle_hexserius.smp` - Invalid version length: [corrupted value]
- `limbo_lair_ne.smp` - Invalid version length: 5782988320908W
- Many more...

**Root Cause:** 
- Files may be corrupted during transfer
- Binary files not transferred correctly (text mode instead of binary)
- Incomplete file transfers
- Wrong file format/version

**Solution:**
1. **Re-extract from original archive:**
   ```bash
   # In WSL
   cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
   tar -xzf data.tar.gz -C data/ --overwrite
   ```

2. **Verify binary integrity:**
   ```bash
   # Check file sizes match original
   ls -lh data/*.smp | head -20
   ```

3. **Re-copy from original VM:**
   - Use binary-safe transfer method (scp, rsync, tar over network)
   - Avoid text-based copy methods (Windows Explorer, basic FTP)

4. **Check file permissions:**
   ```bash
   chmod 644 data/*.smp data/*.ssi
   ```

---

### 4. Zones 1205 and 1206 Still Not Loading

**Symptoms:**
- Warnings: `[WARNING] HeroItemManager::createAllHeroItems() - Zone 1205 does not exist...`
- Errors: `Error : getZoneByZoneID() : No Such ZoneInfo [1205]`

**Root Cause Analysis:**
From the console output, these zones are being **attempted to load**, but failing during initialization:
- `castle_pentanus.smp` - Invalid version length error
- `castle_hexserius.smp` - Invalid version length error

**Solution:**
1. Fix the corrupted `.smp` files (see Issue #3 above)
2. Restart the server after fixing files
3. Verify zones load with: `./scripts/diagnose/check_zone_loading.sh`

---

## Error Priority

1. **P0 (Critical):** Missing `VolumeType` column - affects ALL item loading
2. **P1 (High):** Corrupted zone files - prevents specific zones from loading
3. **P2 (Medium):** Missing zone files - zones skipped but server continues

## Recommended Action Plan

### Step 1: Fix Schema Issue (VolumeType)
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./scripts/fix/fix_volumetype_column.sh
```

### Step 2: Fix Corrupted Zone Files
```bash
# Option A: Re-extract from archive
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
tar -xzf data.tar.gz -C data/ --overwrite

# Option B: Re-copy from original VM using binary-safe method
# (e.g., scp, rsync, or tar over network)
```

### Step 3: Verify Fixes
```bash
# Check VolumeType fix
mysql -u root -p -D DARKEDEN -e "DESCRIBE WaterInfo;" | grep VolumeType

# Check zone files
./scripts/diagnose/test_zone_files.sh

# Check zone loading
./scripts/diagnose/check_zone_loading.sh
```

### Step 4: Restart Server
```bash
# Stop existing server
pkill -f gameserver

# Start fresh
./scripts/start/start_gameserver.sh
```

### Step 5: Monitor Logs
```bash
# Watch for errors
tail -f log/gameserver.log | grep -E "(ERROR|WARNING)"

# Check DB errors
tail -f bin/DBError.log

# Check zone load errors
cat log/zoneLoadError.txt
```

## Additional Notes

- **Case Sensitivity:** File paths are case-sensitive on Linux/WSL. Ensure exact matches.
- **Binary Files:** Always transfer binary files (`.smp`, `.ssi`, `.bin`) using binary-safe methods.
- **File Permissions:** Ensure zone files are readable (`chmod 644`).
- **Server Restart Required:** Any database schema changes or file additions require a full server restart.

## Related Documentation

- `SCHEMA_MISMATCH_VOLUMETYPE.md` - Detailed VolumeType fix guide
- `ZONES_1205_1206_NOT_LOADING.md` - Zone loading troubleshooting
- `FILE_TYPES.md` - Explanation of `.smp`, `.ssi`, and other file types

