# Database Analysis - Missing Tables vs InfoManagers

## Summary

After checking `DARKEDEN.sql` against the InfoManagers referenced in `ItemInfoManager.cpp`, I found several **MISSING TABLES** in the database.

## ✅ Tables That EXIST in Database

All the tables we've been fixing exist:
- ✅ SweeperBonusInfo
- ✅ TrouserInfo  
- ✅ SerumInfo
- ✅ VampireETCInfo
- ✅ SwordInfo
- ✅ All standard weapon/armor tables (ARInfo, BladeInfo, CoatInfo, etc.)
- ✅ All Vampire item tables (VampireWeaponInfo, VampireAmuletInfo, etc.)
- ✅ All Ousters item tables (OustersArmsbandInfo, etc.)
- ✅ Event tables (EventGiftBoxInfo, EventStarInfo, EventETCInfo, EventTreeInfo, EventItemInfo)
- ✅ QuestItemInfo
- ✅ RelicInfo
- ✅ BloodBibleInfo
- ✅ CastleSymbolInfo
- ✅ LearningItemInfo
- ✅ All other standard item tables

## ❌ Tables That are MISSING from Database

These InfoManagers are referenced in `ItemInfoManager.cpp` but their corresponding tables **DO NOT EXIST** in `DARKEDEN.sql`:

1. **CommonQuestItemInfo** - Referenced at line 705-707
2. **CheckMoneyInfo** - Referenced at line 715-717
3. **CueOfAdamInfo** - Referenced at line 720-723
4. **ContractOfBloodInfo** - Referenced at line 725-728
5. **VampireWingItemInfo** - Referenced at line 736-739
6. **OustersWingItemInfo** - Referenced at line 741-744
7. **SlayerTunningItemInfo** - Referenced at line 746-749
8. **VampireTunningItemInfo** - Referenced at line 751-754
9. **OustersTunningItemInfo** - Referenced at line 756-759
10. **CallNPCCardInfo** - Referenced at line 761-764
11. **OustersHarmonicPendentInfo** - Referenced at line 520-523
12. **EventBallInfo** - May be referenced elsewhere

## Impact

**Good News:** Our fixes with error handling (try-catch blocks, COALESCE) will prevent crashes for these missing tables. The server will:
- Catch the SQL exception
- Log a warning message
- Continue with empty manager (m_InfoCount=0)
- Server will NOT crash

**Bad News:** Items from these categories will not be available in the game if the tables don't exist.

## Recommendation

1. **Verify if these tables should exist:** Check if these are:
   - Legacy features that were removed
   - New features not yet implemented
   - Tables with different names

2. **For missing tables that SHOULD exist:** Create empty tables with proper structure, or import from a backup

3. **For missing tables that are INTENTIONAL:** The error handling we added will handle this gracefully - the server will just skip loading these items

## Next Steps

The fixes we've applied (COALESCE + error handling) will prevent crashes. When the server runs:
- Missing tables → Warning logged, empty manager created
- Existing tables → Data loaded normally
- Empty tables → m_InfoCount=0, no crash

**All 20 InfoManagers we've fixed so far will work correctly even if their tables are empty or missing.**

