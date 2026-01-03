# Database Table Comparison Report

**Date:** December 25, 2025  
**Purpose:** Compare reference SQL files with current database structure

---

## 📊 Summary

### USERINFO Database
- ✅ **Perfect Match**: 5 tables in both reference and current
- ✅ All expected tables present

### DARKEDEN Database
- Reference SQL: **372 tables**
- Current Database: **432 tables** (60 more tables)
- ⚠️ **30 tables missing** from current database (in reference but not current)
- ✅ **90+ extra tables** in current database (may be from newer version)

---

## ⚠️ Missing Tables (Critical Check)

These tables exist in the reference SQL but are **missing** from your current DARKEDEN database:

1. `AbnormalList_copy`
2. `ClientVersion_bak`
3. `GoodsList`
4. `GoodsListInfo_bak`
5. `GroupListInfo`
6. `IllegalPlayerInfo`
7. `MACBlockInfo`
8. `PetTypeInfo_bak`
9. `SkillDomainInfo`
10. `SkillSave`
11. `SkillTreeInfo`
12. `SkullInfo`
13. `SkullObject`
14. `Slang`
15. `Slayer`
16. `SlayerPortalItemInfo`
17. `SlayerPortalItemObject`
18. `SlayerWeaponRewardInfo`
19. `SpecialEvent`
20. `SpeedHackPlayer`
21. `SubInventoryInfo`
22. `SubInventoryObject`
23. `SweeperBonusInfo`
24. `SweeperInfo`
25. `SweeperObject`
26. `SweeperOwnerInfo`
27. `SweeperSetInfo`
28. `SwordInfo`
29. `SwordObject`
30. `SystemAvailabilities`

---

## ✅ Important Tables Status

### WorldDBInfo
- ✅ **EXISTS** in reference SQL
- ⚠️ **Status**: Check if it exists in current database (servers failed saying it doesn't exist)

**Note:** If WorldDBInfo is missing, use the script:
```bash
mysql -u elcastle -pelca005 DARKEDEN < modernization/scripts/create_worlddbinfo_table.sql
```

---

## 📝 Analysis

### Missing Tables Analysis

**Potentially Critical:**
- `SystemAvailabilities` - Used by server code (SystemAvailabilitiesManager)
- `SkillDomainInfo` - Skill system related
- `SkillSave` - Skill saving
- `SkillTreeInfo` - Skill tree structure
- `Slayer`, `SkullInfo`, `SkullObject` - Game mechanics
- `SweeperBonusInfo`, `SweeperInfo`, `SweeperObject`, `SweeperSetInfo` - Game mechanics
- `SubInventoryInfo`, `SubInventoryObject` - Inventory system
- `GoodsList` - Items/Goods
- `GroupListInfo` - Group/party system

**Likely Not Critical (backups/copies):**
- `AbnormalList_copy`
- `ClientVersion_bak`
- `GoodsListInfo_bak`
- `PetTypeInfo_bak`

**Administrative/Logging:**
- `IllegalPlayerInfo`
- `MACBlockInfo`
- `SpeedHackPlayer`
- `Slang`

---

## 🔍 How to Check if Tables Are Actually Needed

1. **Search codebase for table usage:**
   ```bash
   grep -r "SystemAvailabilities" src/
   grep -r "SkillDomainInfo" src/
   grep -r "SweeperBonusInfo" src/
   ```

2. **Check if tables are queried at startup:**
   - Server logs will show which tables are accessed
   - Missing critical tables will cause server startup failures

3. **Test server startup:**
   - Start servers and check error messages
   - Errors will indicate which missing tables are actually required

---

## 📋 Recommendations

### Immediate Action

1. **Create WorldDBInfo table** (if missing):
   ```bash
   mysql -u elcastle -pelca005 DARKEDEN < modernization/scripts/create_worlddbinfo_table.sql
   ```

2. **Test server startup** and identify which missing tables cause errors

3. **Priority tables to check:**
   - `SystemAvailabilities` - Likely needed (referenced in code)
   - `SkillDomainInfo`, `SkillTreeInfo`, `SkillSave` - If skill system is used
   - `GoodsList` - If needed for item management

### Long-term

1. **Compare table structures** - Some tables might have different names in newer version
2. **Check if "missing" tables were renamed** in the newer database schema
3. **Create missing tables** from reference SQL if they're needed

---

## 📚 Reference Files

- Reference DARKEDEN.sql: `server-master/initdb/DARKEDEN.sql` (372 tables)
- Reference USERINFO.sql: `server-master/initdb/USERINFO.sql` (5 tables)
- Current DARKEDEN: 432 tables
- Current USERINFO: 5 tables

---

## 🔧 Script to Re-run Comparison

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server
./modernization/scripts/compare_tables.sh
```

---

**Note:** The reference SQL files are from an older version. Some "missing" tables may have been:
- Removed in newer versions
- Renamed/consolidated
- Replaced with different structures

Test the servers to see which tables are actually required! 🚀

