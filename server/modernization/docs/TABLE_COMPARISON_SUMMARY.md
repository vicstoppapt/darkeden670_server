# Database Table Comparison Summary

**Date:** December 25, 2025  
**Comparison:** `server-master/initdb/` SQL files vs Current Database

---

## ✅ USERINFO Database

**Status:** ✅ Perfect Match
- Reference: 5 tables
- Current: 5 tables
- All tables match exactly

**Tables:**
1. ✅ LoginData
2. ✅ LoginPlayerData
3. ✅ LogoutPlayerData
4. ✅ UserStat
5. ✅ UserStatus

---

## 📊 DARKEDEN Database

**Status:** ⚠️ Some Differences

### Statistics
- **Reference SQL:** 372 tables
- **Current Database:** 432 tables (+60 tables)
- **Missing from Current:** 30 tables (from reference)
- **Extra in Current:** 90+ tables (not in reference)

### Key Finding: WorldDBInfo
- ✅ **EXISTS** in reference SQL
- ⚠️ **Status Unknown** - Servers failed saying it doesn't exist, but comparison script says it exists
- **Action:** Verify and create if missing using `create_worlddbinfo_table.sql`

---

## ⚠️ Missing Tables (30 total)

### Critical/Important (Likely Needed)

1. **SystemAvailabilities** ⚠️
   - **Used by:** `SystemAvailabilitiesManager.cpp`
   - **Conditional:** Only if `__CHINA_SERVER__`, `__THAILAND_SERVER__`, or `__GLOBAL_SERVER__` defined
   - **Status:** Check if needed based on compile flags

2. **SkillDomainInfo** ⚠️
   - Skill system related

3. **SkillSave** ⚠️
   - Skill saving functionality

4. **SkillTreeInfo** ⚠️
   - Skill tree structure

5. **GoodsList** ⚠️
   - Items/Goods management

6. **SweeperBonusInfo**, **SweeperInfo**, **SweeperObject**, **SweeperSetInfo**, **SweeperOwnerInfo** ⚠️
   - Sweeper game mechanics (used in code)

7. **SubInventoryInfo**, **SubInventoryObject** ⚠️
   - Sub-inventory system

8. **Slayer**, **SkullInfo**, **SkullObject** ⚠️
   - Game mechanics (Slayer race, skulls)

9. **GroupListInfo** ⚠️
   - Group/Party system

### Less Critical (Backups/Copies)

- `AbnormalList_copy`
- `ClientVersion_bak`
- `GoodsListInfo_bak`
- `PetTypeInfo_bak`

### Administrative/Logging

- `IllegalPlayerInfo`
- `MACBlockInfo`
- `SpeedHackPlayer`
- `Slang`
- `SpecialEvent`

### Other

- `SlayerPortalItemInfo`, `SlayerPortalItemObject`
- `SlayerWeaponRewardInfo`
- `SwordInfo`, `SwordObject`

---

## 🔍 How Tables Are Used

### SystemAvailabilities
**Code:** `SystemAvailabilitiesManager.cpp`
- Only used if server compiled with `__CHINA_SERVER__`, `__THAILAND_SERVER__`, or `__GLOBAL_SERVER__`
- Otherwise, defaults to all systems available
- **Recommendation:** Create if needed, but may not be required for default build

### SweeperBonusInfo
**Code:** Used in multiple packet handlers
- Game mechanics related
- **Recommendation:** Create if sweeper features are used

---

## 📋 Recommendations

### Immediate Actions

1. **Create WorldDBInfo** (if actually missing):
   ```bash
   mysql -u elcastle -pelca005 DARKEDEN < modernization/scripts/create_worlddbinfo_table.sql
   ```

2. **Verify WorldDBInfo exists:**
   ```sql
   SHOW TABLES LIKE 'WorldDBInfo';
   ```

3. **Test server startup** and check which missing tables cause errors

### Testing Approach

1. **Start servers** and see what errors occur
2. **Errors will indicate** which tables are actually required
3. **Create missing tables** from reference SQL if needed

### Optional (If Needed)

Create missing tables from reference SQL file:
```bash
# Extract specific table creation from reference SQL
grep -A 50 "CREATE TABLE \`SystemAvailabilities\`" server-master/initdb/DARKEDEN.sql
```

---

## 💡 Important Notes

1. **Reference SQL is older** - Some "missing" tables may have been:
   - Removed in newer versions
   - Renamed/consolidated
   - Replaced with different structures

2. **Current database has 60 MORE tables** - This suggests:
   - Current database is from a newer version
   - Some tables may have been added/renamed
   - "Missing" tables might exist under different names

3. **Best approach:**
   - Test server startup
   - Create tables as errors appear
   - Don't preemptively create all "missing" tables

---

## 🔧 Script to Re-run Comparison

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server
./modernization/scripts/compare_tables.sh
```

---

**Bottom Line:** 
- USERINFO: ✅ Perfect
- DARKEDEN: Most likely fine (432 vs 372 tables), but create WorldDBInfo if missing
- Test servers to see what's actually needed! 🚀

