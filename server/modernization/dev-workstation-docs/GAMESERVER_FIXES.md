# Gameserver Startup Errors - Investigation & Fixes

**Date:** December 28, 2024  
**Issue:** Gameserver failing to start with "Cannot find option" error in GloveInfoManager

## Problem Identified

The gameserver was crashing during initialization with:
```
Error : ׷ ɼ ܴ. (Cannot find option)
 void GameServer::init()
  void ObjectManager::init()
   void ItemInfoManager::init()
    void InfoClassManager::init()
     virtual void GloveInfoManager::load()
```

## Root Cause

The SQL query in `Glove.cpp` was missing required columns that exist in the database:
- **Missing `ReqAbility`** - The code reads this at line 336, but it wasn't in the SELECT query
- **Missing `DefaultOption`** - The code reads this at line 346, but it wasn't in the SELECT query (note: column is `DefaultOption`, not `DefaultOptions`)

The query was selecting columns in the wrong order, causing the code to read wrong values from wrong positions.

## Fixes Applied

### 1. Fixed GloveInfoManager SQL Query
**File:** `src/server/gameserver/item/Glove.cpp` (line 313)

**Before:**
```sql
SELECT ItemType, Name, EName, Price, VolumeType, Volume, Weight, Ratio, Durability, Defense, Protection, ItemLevel, UpgradeRatio, UpgradeCrashPercent, NextOptionRatio, NextItemType, DowngradeRatio FROM GloveInfo
```

**After:**
```sql
SELECT ItemType, Name, EName, Price, VolumeType, Volume, Weight, Ratio, Durability, Defense, Protection, ReqAbility, ItemLevel, DefaultOption, UpgradeRatio, UpgradeCrashPercent, NextOptionRatio, NextItemType, DowngradeRatio FROM GloveInfo
```

**Changes:**
- Added `ReqAbility` column (read by code at position 11)
- Added `DefaultOption` column (read by code at position 13)
- Column order now matches the code's reading order

### 2. Rebuilt libServerCore with Fixed Timeval
**File:** `src/server/Timeval.cpp` was already fixed (DWORD fix)
- Rebuilt `Timeval.o` and updated `libServerCore.a`

### 3. Rebuilt GameServerPackets Library
- Rebuilt packet library to ensure all methods are available

## Current Status

### ✅ Fixed
- GloveInfoManager SQL query - now includes all required columns
- Properties.cpp - Windows line ending compatibility (removes `\r` characters)
- Database connection - loginserver and sharedserver connect successfully to MySQL 8
- libServerCore - rebuilt with fixed Timeval

### ⚠️ Remaining Issues

**Build Errors (Preventing gameserver from building):**
1. Missing methods in various classes:
   - `Inventory::findItemOID(unsigned long, unsigned char&, unsigned char&) const`
   - `Inventory::deleteItem(unsigned long)`
   - `PlayerCreature::addTimeLimitItem(Item*, unsigned long)`
   - `Zone::getCreature(unsigned long) const`
   - `GQuestManager::accept(unsigned long)`
   - `GQuestManager::cancel(unsigned long)`
   - `Store::setStoreItem(unsigned char, Item*, unsigned long)`

**Note:** These linking errors are **separate from the database modernization** and appear to be existing code issues where:
- Methods are declared but not implemented
- Methods are implemented but not in the linked libraries
- Library linking order issues

## Other Item Classes Checked

The following item classes were checked and appear to have correct SQL queries:
- ✅ **VampireEarring** - Has `DefaultOption` and `ReqAbility` in query
- ✅ **VampireWeapon** - Has `DefaultOption` and `ReqAbility` in query  
- ⚠️ **Water, WarItem, VampireWingItem** - Simple queries (may need checking if errors occur)
- ⚠️ **VampireRing, VampireNecklace** - Missing `ReqAbility` and `DefaultOption` in queries (may cause similar errors)

## Next Steps

1. **Fix Remaining Linking Errors:**
   - Find missing method implementations
   - Ensure all libraries are properly built and linked
   - Check library linking order in Makefile

2. **Check Other Item Classes:**
   - Verify all item classes have correct SQL queries matching database schema
   - Test each item class load() function

3. **Test Gameserver Startup:**
   - Once build succeeds, test gameserver startup
   - Verify no more "Cannot find option" errors
   - Check that all item managers load successfully

4. **Ensure Prerequisites:**
   - Start loginserver first
   - Start sharedserver second  
   - Then start gameserver

## Database Schema Reference

**GloveInfo table columns:**
- ItemType, NextItemType, Name, EName, Price, VolumeType, Volume, Weight, Ratio, Durability
- Defense, Protection, ReqAbility, ItemLevel, **DefaultOption** (not DefaultOptions!)
- UpgradeCrashPercent, UpgradeRatio, NextOptionRatio, DowngradeRatio, Race

## Files Modified

1. `src/server/gameserver/item/Glove.cpp` - Fixed SQL query
2. `src/Core/Properties.cpp` - Added `\r` trimming for Windows compatibility
3. `src/server/Timeval.cpp` - Already fixed (DWORD issue)
4. `lib/libServerCore.a` - Rebuilt with fixed Timeval

## Testing Checklist

- [ ] Gameserver builds successfully (fix linking errors first)
- [ ] Gameserver starts without "Cannot find option" error
- [ ] GloveInfoManager loads successfully
- [ ] All item managers load without errors
- [ ] Gameserver connects to database
- [ ] Gameserver connects to loginserver and sharedserver
- [ ] No runtime crashes during initialization

