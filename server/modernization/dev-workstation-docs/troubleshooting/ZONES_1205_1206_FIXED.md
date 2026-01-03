# Fix Applied: Zones 1205 and 1206 Loading Issue

## Problem
Zones 1205 and 1206 were not loading, causing warnings:
- `[WARNING] HeroItemManager::createAllHeroItems() - Zone 1205 does not exist`
- `[WARNING] HeroItemManager::createAllHeroItems() - Zone 1206 does not exist`
- `Error: getZoneByZoneID() : No Such ZoneInfo [1205]`
- `Error: getZoneByZoneID() : No Such ZoneInfo [1206]`

## Root Cause
The `ZoneGroupInfo` table was missing the `ServerID` value for `ZoneGroupID = 2` (the zone group containing zones 1205 and 1206). The database query returned an empty result, which prevented the zones from being loaded.

## Fix Applied
1. Ran diagnostic script: `./scripts/diagnose/check_zones_1205_1206.sh`
2. The script detected the missing `ServerID` in `ZoneGroupInfo` for ZoneGroupID 2
3. Updated `ZoneGroupInfo.ServerID` to `0` to match `gameserver.conf ServerID`

## Verification Steps
After restarting the gameserver:

1. Check that zones 1205 and 1206 appear in the zone initialization output:
   ```
   @@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@
   @@@@@@@@@@@@@@@ [1205]th ZONE INITIALIZATION SUCCESS @@@@@@@@@@@@@@@
   @@@@@@@@@@@@@@@ [1206]th ZONE INITIALIZATION START @@@@@@@@@@@@@@@
   @@@@@@@@@@@@@@@ [1206]th ZONE INITIALIZATION SUCCESS @@@@@@@@@@@@@@@
   ```

2. Verify no warnings appear for zones 1205/1206 in HeroItemManager, WayPointManager, or DragonEyeManager

3. If issues persist, verify the database entry:
   ```sql
   SELECT ZoneGroupID, ServerID, WorldID FROM ZoneGroupInfo WHERE ZoneGroupID = 2;
   ```
   Should show: `2 | 0 | 1` (or matching your gameserver.conf values)

## Files Modified
- `ZoneGroupInfo` table in database: Updated `ServerID` for `ZoneGroupID = 2`

## Related Scripts
- `scripts/diagnose/check_zones_1205_1206.sh` - Diagnostic and auto-fix script

