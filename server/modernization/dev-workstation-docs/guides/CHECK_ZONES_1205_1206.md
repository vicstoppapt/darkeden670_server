# Troubleshooting: Zones 1205 and 1206 Not Loading

## Problem

The server reports:
```
[WARNING] HeroItemManager::createAllHeroItems() - Zone 1205 does not exist for Ousters HeroItem 7 (skipped)
[WARNING] HeroItemManager::createAllHeroItems() - Zone 1206 does not exist for Ousters HeroItem 8-11 (skipped)
Error: getZoneByZoneID() : No Such ZoneInfo [1205]
Error: getZoneByZoneID() : No Such ZoneInfo [1206]
```

## Root Cause Analysis

The error "No Such ZoneInfo" comes from `getZoneByZoneID()` in `ZoneUtil.cpp` (line 2437). This function:

1. **First checks:** `g_pZoneInfoManager->getZoneInfo(ZID)` 
   - If this fails, throws "No Such ZoneInfo"
2. **Then checks:** `g_pZoneGroupManager->getZoneGroup(ZoneGroupID)`
3. **Finally gets:** `pZoneGroup->getZone(ZID)`

Since the error says "No Such ZoneInfo", it means:
- **ZoneInfoManager doesn't have these zones**, which means either:
  - They don't exist in the `ZoneInfo` table in the database, OR
  - ZoneInfoManager failed to load them during startup

## Diagnosis Steps

### 1. Check if zones exist in database

Run this SQL query:
```sql
SELECT ZoneID, ZoneGroupID, FullName, ShortName, SmpFileName, SSIFilename 
FROM DARKEDEN.ZoneInfo 
WHERE ZoneID IN (1205, 1206);
```

**Expected:** Should return 2 rows if zones exist.

### 2. Check if zone files exist

```bash
ls -lh data/castle_hexserius.*
```

**Expected:** Should see `.smp` and `.ssi` files (we already verified these exist).

### 3. Check zone loading logs

Look for zone initialization errors in `log/gameserver.log`:
```bash
grep -i "zone.*120[56]" log/gameserver.log
grep -i "ERROR.*zone" log/gameserver.log | tail -20
```

Also check for zone loading errors:
```bash
cat log/zoneLoadError.txt 2>/dev/null | grep "120[56]"
```

### 4. Check ZoneInfoManager loading

During server startup, ZoneInfoManager loads all zones from the `ZoneInfo` table. If zones 1205/1206 don't appear in the logs, they might not be in the database.

## Most Likely Causes

### **Cause 1: Zones not in database** ⚠️ MOST LIKELY

The zones might not exist in the `ZoneInfo` table, even though the files exist.

**Solution:** Insert the zones into the `ZoneInfo` table.

### **Cause 2: Zones failed to load**

The zones exist in the database but failed to load during `ZoneGroupManager::load()` because:
- Missing `.smp` files (we already fixed this for 1206)
- Missing `.ssi` files (we already verified 1206 has this)
- ZoneGroup doesn't exist
- Other initialization errors

**Solution:** Check `log/zoneLoadError.txt` and `log/gameserver.log` for initialization errors.

### **Cause 3: Wrong ZoneGroupID**

The zones might have an invalid `ZoneGroupID` that doesn't exist in `ZoneGroupInfo`.

**Solution:** Verify the `ZoneGroupID` exists:
```sql
SELECT ZoneGroupID FROM DARKEDEN.ZoneGroupInfo WHERE ZoneGroupID = (SELECT ZoneGroupID FROM ZoneInfo WHERE ZoneID = 1206);
```

## Solution

### Quick Fix: Verify Database

1. **Check if zones exist:**
   ```bash
   wsl bash -c "mysql -u root -p'c547vk92b1ELV\"' DARKEDEN -e 'SELECT ZoneID, ZoneGroupID, FullName, SmpFileName FROM ZoneInfo WHERE ZoneID IN (1205, 1206);'"
   ```

2. **If zones don't exist, add them:**
   - Check another similar zone (e.g., 1204) for the structure
   - Insert zones 1205 and 1206 with correct `ZoneGroupID` and filenames

3. **If zones exist, check ZoneGroup:**
   ```sql
   SELECT ZoneGroupID FROM ZoneGroupInfo WHERE ZoneGroupID IN (
       SELECT ZoneGroupID FROM ZoneInfo WHERE ZoneID IN (1205, 1206)
   );
   ```

---

**Next Steps:**
1. Run the database query to check if zones exist
2. Check zone loading logs for initialization errors
3. If zones don't exist in DB, we need to add them
4. If zones exist but failed to load, check initialization errors

