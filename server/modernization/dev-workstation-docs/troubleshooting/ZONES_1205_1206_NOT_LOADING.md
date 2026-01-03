# Troubleshooting: Zones 1205 and 1206 Not Loading

## Problem
Server shows warnings:
```
[WARNING] HeroItemManager::createAllHeroItems() - Zone 1205 does not exist...
[WARNING] HeroItemManager::createAllHeroItems() - Zone 1206 does not exist...
```

## Verification Status
✅ **Zones exist in database** (ZoneID 1205 and 1206 in ZoneInfo table)  
✅ **Zone files exist on disk** (castle_pentanus.* and castle_hexserius.*)  
✅ **Files are valid** (correct sizes, readable)  
❌ **Zones are NOT in server memory** (HeroItemManager can't find them)

## Root Cause Analysis

Since zones exist in the database and files are present, but the server reports they don't exist, the zones likely:
1. **Failed to initialize during server startup** - The zones were attempted but initialization failed
2. **Not being attempted to load** - ZoneGroupID 2 might not be loading, or zones are filtered out

## Diagnostic Steps

### Step 1: Check Console Output
When you start the server manually, check your console for zone initialization messages:

```
@@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@ [1206]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@
```

**If you DON'T see these messages:**
- Zones are not being attempted to load
- Check if ZoneGroupID 2 is being loaded (should see `ZoneGroupID : 2` in logs)

**If you DO see START but not SUCCESS:**
- Zones are failing during initialization
- Look for error messages immediately after the START line
- Check for file path errors or file read errors

### Step 2: Check Zone Load Errors
Check if `log/zoneLoadError.txt` exists:
```bash
cat log/zoneLoadError.txt | grep -E "(1205|1206)"
```

If this file exists with entries for 1205/1206, it will tell you why the zones failed to load.

### Step 3: Verify Database Configuration
Run the diagnostic script:
```bash
./scripts/diagnose/check_zones_db.sh
```

This confirms:
- Zones exist in database
- Files exist on disk
- File paths match database entries

### Step 4: Check Server Configuration
Verify `conf/gameserver.conf` has correct paths:
```bash
grep HomePath conf/gameserver.conf
# Should show: HomePath : /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
```

## Potential Solutions

### Solution 1: Clean Server Restart
Stop the server completely and restart:
```bash
pkill -f gameserver
sleep 2
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./gameserver -f ../conf/gameserver.conf
```

Watch the console output carefully for zone initialization messages.

### Solution 2: Check File Permissions
Ensure zone files are readable:
```bash
ls -la data/castle_pentanus.* data/castle_hexserius.*
chmod 644 data/castle_pentanus.* data/castle_hexserius.*
```

### Solution 3: Verify Database Connection
The server might be connecting to a different database. Check the connection in `conf/gameserver.conf`:
```
DB_HOST : 127.0.0.1
DB_DB : DARKEDEN
DB_USER : elcastle
DB_PASSWORD : elca005
```

Verify the server can actually query these zones:
```sql
SELECT ZoneID, ZoneGroupID, SmpFileName, SSIFilename 
FROM ZoneInfo 
WHERE ZoneID IN (1205, 1206);
```

### Solution 4: Check ZoneGroupInfo
Verify ZoneGroupID 2 is configured correctly:
```sql
SELECT * FROM ZoneGroupInfo WHERE ZoneGroupID = 2;
```

The ServerID should match your server configuration (gameserver.conf has `ServerID : 0`).

### Solution 5: Check for Early Errors
If ZoneGroupID 2 fails to load entirely, all zones in that group (including 1205/1206) won't be loaded. Check for errors when ZoneGroupManager tries to load ZoneGroupID 2.

## Expected Behavior

When zones load successfully, you should see in console:
```
@@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@
... (some initialization messages) ...
@@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION SUCCESS @@@@@@@@@@@@@@@

@@@@@@@@@@@@@@@ [1206]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@
... (some initialization messages) ...
@@@@@@@@@@@@@@@ [1206]th ZONE INITIALIZATION SUCCESS @@@@@@@@@@@@@@@
```

After successful loading, the HeroItemManager warnings should disappear.

## Next Steps

1. **Run diagnostic scripts:**
   ```bash
   ./scripts/diagnose/check_zones_db.sh
   ./scripts/diagnose/test_zone_files.sh
   ./scripts/diagnose/check_zone_loading.sh
   ```

2. **Check console output** when starting server - look for zone initialization messages

3. **Check error logs:**
   - `log/gameserver.log` (may be empty if running manually)
   - `log/zoneLoadError.txt` (if it exists)
   - Console stderr output

4. **Report findings:**
   - Do you see zone initialization START messages for 1205/1206?
   - Do you see any error messages related to these zones?
   - What does `log/zoneLoadError.txt` say (if it exists)?

