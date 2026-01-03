# Final Fix: Zones 1205 and 1206 Loading Issue

## Problem Summary
Zones 1205 and 1206 were not loading despite files existing and database entries being correct.

## Root Causes Found

### 1. Missing ServerID in ZoneGroupInfo (FIXED)
- **Issue:** `ZoneGroupInfo.ServerID` was NULL/empty for ZoneGroupID 2
- **Fix:** Updated to `ServerID = 0` to match `gameserver.conf`
- **Script:** `./scripts/diagnose/check_zones_1205_1206.sh`

### 2. Path Case Sensitivity Issue (FIXED) ⭐ **THIS WAS THE MAIN ISSUE**
- **Issue:** The server code converts the entire `HomePath` to lowercase using `strlwr()`, but the config file had uppercase paths
- **Config had:** `/mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation`
- **Code converted to:** `/mnt/c/games/darkedenv670/dk670_source/server/dev-workstation`
- **Error:** `file does not exist : /mnt/c/games/darkedenv670/dk670_source/server/dev-workstation/data/castle_pentanus.smp`
- **Fix:** Updated `gameserver.conf` to use lowercase path matching what the code expects
- **Script:** `./scripts/fix/fix_zone_path_case.sh`

## Files Modified
1. **`conf/gameserver.conf`** - Changed `HomePath` from uppercase to lowercase
2. **Database:** `ZoneGroupInfo.ServerID` for ZoneGroupID 2 set to 0

## Verification Steps

### Before Restarting Server:
```bash
# 1. Verify config path
grep "^HomePath" conf/gameserver.conf
# Should show: HomePath : /mnt/c/games/darkedenv670/dk670_source/server/dev-workstation

# 2. Verify files exist at lowercase path
ls -la /mnt/c/games/darkedenv670/dk670_source/server/dev-workstation/data/castle_pentanus.*
ls -la /mnt/c/games/darkedenv670/dk670_source/server/dev-workstation/data/castle_hexserius.*

# 3. Verify database
mysql -u root -p -D DARKEDEN -e "SELECT ZoneGroupID, ServerID FROM ZoneGroupInfo WHERE ZoneGroupID = 2;"
# Should show: 2 | 0
```

### After Restarting Server:
1. Check for zone initialization messages:
   ```
   @@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@
   @@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION SUCCESS @@@@@@@@@@@@@@@
   @@@@@@@@@@@@@@@ [1206]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@
   @@@@@@@@@@@@@@@ [1206]th ZONE INITIALIZATION SUCCESS @@@@@@@@@@@@@@@
   ```

2. Verify no warnings in logs:
   ```bash
   grep -i "zone 1205\|zone 1206" log/gameserver.log | grep -i "does not exist\|error"
   # Should return nothing
   ```

3. Check zoneLoadError.txt:
   ```bash
   grep -E "1205|1206" bin/zoneLoadError.txt
   # Should return nothing (or old entries from before fix)
   ```

## How to Restart Server

```bash
# Stop existing server
pkill -f gameserver

# Start server
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./scripts/start/start_gameserver.sh

# OR start manually to see output:
cd bin
./gameserver -f ../conf/gameserver.conf
```

## Why This Happened

The server code (in `Zone.cpp`) uses `strlwr()` to convert file paths to lowercase for consistency. However, Windows filesystem is case-insensitive while WSL/Unix filesystems are case-sensitive. When the config had uppercase paths but the code converted them to lowercase, the path resolution failed even though both paths existed.

## Prevention

Always use lowercase paths in `gameserver.conf` to match what the code expects:
```
HomePath : /mnt/c/games/darkedenv670/dk670_source/server/dev-workstation
```

Instead of:
```
HomePath : /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
```

## Related Files
- `src/server/gameserver/Zone.cpp` - Contains `strlwr()` conversion logic
- `conf/gameserver.conf` - Configuration file (now fixed)
- `scripts/fix/fix_zone_path_case.sh` - Auto-fix script
- `scripts/diagnose/check_zones_1205_1206.sh` - Diagnostic script

