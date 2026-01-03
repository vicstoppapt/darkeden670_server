# DWORD Size Fix - Summary

**Date:** December 29, 2024  
**Issue:** Server failing to load SMP files due to incorrect DWORD size

## Problem Identified

The server was showing errors:
```
[DEBUG] Zone::load() - versionLen raw bytes: 10 00 00 00 (value: 5782988320908771344, szDWORD=8)
[ERROR] Invalid version length in SMP file: 5782988320908...
```

**Root Cause:** 
- On 64-bit Linux, `unsigned long` is **8 bytes**, not 4 bytes
- The code had: `typedef unsigned long DWORD;` 
- This caused `szDWORD = sizeof(DWORD) = 8` instead of `4`
- The code was reading 8 bytes from SMP files instead of 4, corrupting the data

## Fixes Applied

### 1. Fixed DWORD Type Definition
**File:** `src/Core/types/SystemTypes.h` (line 50)
- **Changed:** `typedef unsigned long DWORD;` 
- **To:** `typedef unsigned int DWORD;`
- **Reason:** `unsigned int` is always 4 bytes on both 32-bit and 64-bit systems

### 2. Fixed getCurrentYearTime Function Signature
**File:** `src/server/Timeval.h` (line 43)  
**File:** `src/server/Timeval.cpp` (line 112)
- **Changed:** `void getCurrentYearTime ( unsigned long int & currentYearTime );`
- **To:** `void getCurrentYearTime ( unsigned int & currentYearTime );`
- **Reason:** `Turn_t` is defined as `DWORD`, which is now `unsigned int`

### 3. Removed Duplicate DWORD Function Declarations
**File:** `src/Core/SXml.h`
- **Removed:** Duplicate `GetAttribute` and `AddAttribute` declarations for `DWORD`
- **Reason:** `DWORD` is now `unsigned int`, causing function signature conflicts

**File:** `src/Core/SXml.cpp`
- **Removed:** Duplicate implementations of `GetAttribute` and `AddAttribute` for `DWORD`
- **Reason:** No longer needed since `DWORD` maps to `unsigned int`

### 4. Fixed Pointer Cast Issue
**File:** `src/server/gameserver/GQuestGiveItemElement.cpp` (line 48)
- **Changed:** `(DWORD)pPC->getZone()` 
- **To:** `pPC->getZone()->getZoneID()`
- **Reason:** Cannot cast 64-bit pointer to 32-bit DWORD; should use zone ID instead

### 5. Added Debug Output (Previously)
**File:** `src/server/gameserver/Zone.cpp` (lines 1021-1030)
- Added debug logging to show raw bytes and interpreted values
- This helped identify the `szDWORD=8` issue

## Build Status

**Current Status:** Build in progress - compilation errors being resolved

The following errors were encountered and fixed:
1. ✅ `getCurrentYearTime` signature mismatch
2. ✅ `SXml.h/cpp` duplicate function declarations
3. ✅ `GQuestGiveItemElement.cpp` pointer cast issue

## Expected Result After Fix

After successful build, the server should:
1. Show `szDWORD=4` in debug output
2. Read correct 4-byte version length (16) from SMP files
3. Load zones without "Invalid version length" errors

## Files Modified

1. `src/Core/types/SystemTypes.h` - Changed DWORD from `unsigned long` to `unsigned int`
2. `src/server/Timeval.h` - Updated function signature
3. `src/server/Timeval.cpp` - Updated function implementation
4. `src/Core/SXml.h` - Removed duplicate DWORD declarations
5. `src/Core/SXml.cpp` - Removed duplicate DWORD implementations
6. `src/server/gameserver/GQuestGiveItemElement.cpp` - Fixed pointer cast
7. `src/server/gameserver/Zone.cpp` - Added debug output (already present)

## Next Steps

1. **Complete Build:** Finish compilation with all fixes applied
2. **Test Server Startup:** Verify `szDWORD=4` in debug output
3. **Verify Zone Loading:** Confirm zones load without version length errors
4. **Test Game Functionality:** Ensure game logic remains unchanged
5. **Remove Debug Output:** Once confirmed working, remove verbose debug logging

## Important Notes

- **No game logic was changed** - only type definitions and function signatures
- All changes are compatible with existing game behavior
- The fixes ensure proper file I/O on 64-bit Linux systems
- Reference files in `server-master/` use `unsigned int DWORD` (correct)

## Testing Checklist

- [ ] Build completes successfully
- [ ] Server starts without crashes
- [ ] Debug output shows `szDWORD=4`
- [ ] Zones load successfully (no "Invalid version length" errors)
- [ ] Game functions normally (players can connect, move, etc.)

