# Troubleshooting: Missing or Corrupted Zone Files

## Problem

The server reports many zones as "No Such ZoneInfo" with warnings like:
```
[WARNING] WayPointManager::load() - Zone 1205 does not exist for WayPoint (skipped)
[WARNING] HeroItemManager::createAllHeroItems() - Zone 1205 does not exist for Ousters HeroItem 4 (skipped)
```

This happens when zone files (`.smp` and `.ssi`) are either:
1. **Missing** - Files don't exist in the `data/` directory
2. **Corrupted** - Files exist but have invalid format (e.g., "Invalid version length in SMP file")

## Diagnosis

Run the zone analysis script:
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./scripts/diagnose/analyze_missing_zones.sh
```

This will show:
- Which zones have missing files
- Which zones have corrupted files
- Which zones are OK

## Common Issues

### Missing Zone Files

**Symptoms:**
- `[ERROR] file does not exist : /path/to/zone.smp`
- Zone is skipped during initialization

**Affected Zones (partial list from your server):**
- Zones 13, 31-34, 41-44, 51-54, 61-64, 81, 91-94
- Zones 1001, 1002, 1008, 1010
- Zones 1111-1113, 1124, 1126, 1322-1323
- Castle zones: 1201-1206

**Solution:**
1. **Re-extract from archive:**
   ```bash
   cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
   ./scripts/fix/fix_zone_files.sh
   ```

2. **Or copy from original VM server:**
   - Use binary-safe transfer (scp, rsync, or tar over network)
   - Ensure all `.smp` and `.ssi` files are transferred

### Corrupted Zone Files

**Symptoms:**
- `[ERROR] Invalid version length in SMP file: 268435456`
- File exists but server cannot parse it

**Root Causes:**
1. **Byte order/endianness issues** - File transferred with wrong encoding
2. **Incomplete file transfer** - File truncated during copy
3. **Wrong file format** - File from different version

**Solution:**
1. **Re-extract from clean archive:**
   ```bash
   cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
   tar -xzf data.tar.gz -C data/ --overwrite
   ```

2. **Verify file integrity:**
   - Check file sizes match original
   - Use binary-safe transfer methods (avoid Windows Explorer copy for binary files)

3. **Re-copy from original VM:**
   ```bash
   # From original VM
   tar czf zone_files.tar.gz /path/to/data/*.smp /path/to/data/*.ssi
   
   # Transfer to WSL
   scp user@vm:/path/to/zone_files.tar.gz .
   
   # Extract in WSL
   tar xzf zone_files.tar.gz -C data/
   ```

## Expected File Format

Valid `.smp` files should:
- Start with a 4-byte DWORD (version length) - value between 1-127
- Followed by version string (e.g., "MAP_2000_05")
- Followed by zone geometry data

The first 4 bytes are read as little-endian 32-bit integer.

## Impact

Missing or corrupted zones:
- Cannot be accessed by players
- WayPoints in those zones won't work
- HeroItems placed in those zones won't spawn
- NPCs, monsters, and items in those zones are inaccessible

The server will continue running but with limited functionality.

## Verification

After fixing files, verify:
1. **Check file existence:**
   ```bash
   ./scripts/diagnose/analyze_missing_zones.sh
   ```

2. **Restart server and check logs:**
   ```bash
   ./scripts/start/start_gameserver.sh
   tail -f log/gameserver.log | grep -E "(ZONE INITIALIZATION|file does not exist|Invalid version)"
   ```

3. **Check zoneLoadError.txt:**
   ```bash
   cat log/zoneLoadError.txt
   ```

## Next Steps

1. Identify all missing/corrupted zones using the analysis script
2. Obtain clean zone files from original VM or backup
3. Transfer files using binary-safe method
4. Restart server and verify zones load

