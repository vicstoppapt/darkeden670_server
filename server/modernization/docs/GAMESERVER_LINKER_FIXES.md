# Game Server Linker Fixes

**Date:** December 19, 2024  
**Issue:** Missing `LIBS` variable in gameserver Makefile causing undefined references

## Problem Summary

The gameserver Makefile was missing the `LIBS` variable definition, causing hundreds of undefined reference errors during linking:

- `XMLTree::GetChildCount()` and other XMLTree methods
- `__assert__()` custom assert function
- `filelog()` logging function
- `StringStream` methods
- `ModifyInfo::addLongData()`
- `increaseDomainExp()`, `increaseVampExp()`, `increaseOustersExp()`
- Database functions (`g_pDatabaseManager`, `DatabaseManager::getConnection()`, etc.)
- `Properties::Properties()`, `g_pConfig`
- `typeinfo for Player`

## Root Cause

The `LIBS` variable was commented out but never uncommented/defined, so the linker command `$(CC) -o $@ $(OBJS) $(LIBS) $(SYSLIBS)` was using an empty `LIBS` variable.

## Fix Applied

**File:** `DK670_Source/server/dev-workstation/src/server/gameserver/Makefile`

**Added line 54:**
```makefile
LIBS     = -L$(LIBDIR) -L/usr/lib/x86_64-linux-gnu -lItems -lQuest -lGameServerDatabase -lServerCore -lGameServerPackets -lSkill -lCore -lGameServerBilling -lDEScript -lWar -lCouple -lMission -lCTF -lGameServerCBilling -lxerces-c -lsicuuc -lsicudata
```

**Key changes:**
1. **Added missing `LIBS` variable** with all required libraries
2. **Fixed Xerces library path** from `/usr/local/include/xercesc/lib` (wrong - that's an include path) to `/usr/lib/x86_64-linux-gnu` (system library path)
3. **Library order:** Dependencies first, then dependent libraries
   - `-lCore` must come before libraries that depend on it
   - `-lSkill` must come before game server code that uses skill functions
   - System libraries (`-lxerces-c`, `-lsicuuc`, `-lsicudata`) at the end

## Library Dependencies

- **libCore.a**: Contains `XMLTree`, `__assert__`, `filelog`, `StringStream`, `Properties`, `ModifyInfo`
- **libSkill.a**: Contains `increaseDomainExp()`, `increaseVampExp()`, `increaseOustersExp()`
- **libGameServerDatabase.a**: Contains database functions
- **libServerCore.a**: Contains server core functionality
- **libGameServerPackets.a**: Contains packet definitions
- **libItems.a**, **libQuest.a**: Game content libraries
- **libDEScript.a**: Lua scripting library
- **libWar.a**, **libCouple.a**, **libMission.a**, **libCTF.a**: Feature libraries
- **libGameServerBilling.a**, **libGameServerCBilling.a**: Billing libraries
- **System libraries**: `-lxerces-c` (XML), `-lsicuuc`, `-lsicudata` (ICU Unicode)

## Testing

To test the fix:

```bash
cd DK670_Source/server
./build.sh allgameserver
```

Or build manually:
```bash
cd dev-workstation/src/server/gameserver
make clean
make
```

## Expected Result

After this fix, the gameserver should link successfully with all symbols resolved. The binary should be created at:
`dev-workstation/bin/gameserver`

## Notes

- The build script (`build.sh`) already supports separate builds:
  - `./build.sh allloginserver` - Build only login server
  - `./build.sh allgameserver` - Build only game server  
  - `./build.sh allsharedserver` - Build only shared server
  - `./build.sh all` - Build all servers

- Keep builds separated until all issues are fixed to save time during development

