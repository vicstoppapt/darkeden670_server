# DarkEden v670 Game Server Build Progress

**Date:** December 18, 2025  
**Target:** Building `allgameserver` on WSL Ubuntu 24.04 with GCC 13.x  
**Status:** 🔄 **IN PROGRESS**

---

## Current Status

### Build Progress
- **Started with:** ~500+ errors
- **Current Errors:** Checking...
- **Binary Created:** Not yet
- **Build Time:** Ongoing

---

## Fixes Applied

### Phase 1: Include Path Fixes
- ✅ Fixed TOpackets include paths (GTOAcknowledgement.h, GTOAcknowledgementHandler.cpp)
- ✅ Fixed database include paths (DatabaseManager.h, Connection.h, Statement.h, Result.h)
- ✅ Fixed sharedserver include paths (GameServerManager.h, GameServerPlayer.h)
- ✅ Fixed Thread.h and pthreadAPI.h include paths
- ✅ Fixed GGCommand.h include paths

### Phase 2: Hash Specialization Fixes
- ✅ Fixed hash_map includes in QuestManager.h, QuestInfoManager.h, RewardClassInfoManager.h
- ✅ Fixed hash_map includes in Treasure.h, MonsterInfo.h, PrecedenceTable.h, ItemFactoryManager.h
- ✅ Fixed hash_map includes in GuildManager.h
- ✅ Added hash specialization to headers using hash_map<string, ...>
- ✅ Fixed hash specialization conflicts with proper guards

### Phase 3: Makefile Fixes
- ✅ Fixed TOpackets Makefile (VSHOME definition)
- ✅ Fixed gameserver Makefile syntax errors (EffectScript.o dependencies)
- ✅ Fixed incomplete dependency lines (GQuestAdvancementClassLevelElement, etc.)

### Phase 4: Exception Specification Fixes
- ✅ Added virtual destructor with throw() to ConcreteItem.h template class

### Phase 5: STLPort to Standard Library
- ✅ Fixed slist → list in skill files (100+ files)
- ✅ Created fix_slist_in_skill_files.sh script

---

## Scripts Created

1. `fix_all_hash_map_includes.sh` - Fix hash_map includes in gameserver
2. `fix_slist_in_skill_files.sh` - Fix slist usage in skill files

---

## Files Modified

### Core Files
- `Core/TOpackets/GTOAcknowledgement.h`
- `Core/TOpackets/GTOAcknowledgementHandler.cpp`
- `Core/TOpackets/Makefile`
- `Core/Gpackets/GGCommand.h`

### Server Files
- `server/Thread.h`
- `server/pthreadAPI.h`
- `server/sharedserver/GameServerManager.h`
- `server/sharedserver/GameServerPlayer.h`
- `server/database/DatabaseManager.h`
- `server/database/Connection.h`
- `server/database/Statement.h`
- `server/database/Result.h`
- `server/Mutex.h`

### Game Server Files
- `server/gameserver/Makefile`
- `server/gameserver/mission/QuestManager.h`
- `server/gameserver/mission/QuestInfoManager.h`
- `server/gameserver/mission/RewardClassInfoManager.h`
- `server/gameserver/Treasure.h`
- `server/gameserver/MonsterInfo.h`
- `server/gameserver/PrecedenceTable.h`
- `server/gameserver/ItemFactoryManager.h`
- `server/gameserver/GuildManager.h`
- `server/gameserver/ConcreteItem.h`
- `server/gameserver/skill/*.cpp` (100+ files - slist fixes)

---

## Remaining Issues

- Fixed fstream.h → fstream in ActionMonsterSummon.cpp
- Fixed map/hash_map conversion in ActionRecallParty.cpp
- Fixed StringPool.h hash_map includes
- Fixed ScriptManager.h hash_map includes
- Fixed LevelWarZoneInfoManager.h hash_map includes
- Fixed VariableManager.h hash_map includes
- Fixed ActionMonsterSummon.h destructor exception specification
- Fixed ConditionTalkedBy.cpp pointer cast
- Fixed EffectTileStorm.cpp pointer cast
- Fixed EffectShadowOfStorm.h destructor and hash_map includes
- Fixed PartyAura.cpp map/hash_map conversion
- Fixed slist → list in 100+ skill files
- Current errors: ~11 remaining (checking...)
- Linker errors (if any) will be addressed after compilation succeeds

---

## Next Steps

1. Continue fixing remaining compilation errors
2. Resolve linker errors (if any)
3. Verify binary creation
4. Test server startup

---

**Last Updated:** December 18, 2025 - Build in progress

## Latest Fixes (Night Session)

- Fixed fstream.h → fstream in ActionMonsterSummon.cpp
- Fixed map/hash_map conversion in ActionRecallParty.cpp and PartyAura.cpp
- Fixed StringPool.h, ScriptManager.h, LevelWarZoneInfoManager.h, VariableManager.h hash_map includes
- Fixed ActionMonsterSummon.h destructor exception specification
- Fixed ConditionTalkedBy.cpp and EffectTileStorm.cpp pointer casts
- Fixed EffectShadowOfStorm.h destructor and hash_map includes
- Fixed slist → list in 100+ skill files
- Fixed Lua dependency (installed to /usr/local/lua-5.1.3)
- Current errors: Checking after Lua installation...

