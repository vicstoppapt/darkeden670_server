# Comprehensive Modernization Checklist - Complete Process

**Date:** January 2025  
**Status:** 📋 Complete Reference Document  
**Purpose:** Capture EVERYTHING needed to modernize the DarkEden v670 server codebase for modern Ubuntu/GCC

---

## 🎯 Overview

This document captures ALL modernization steps, fixes, and changes needed before building the server with the fresh Korean source code. **Nothing should be missed.**

---

## ✅ Phase 1: Makefile Modernization

### Step 1.1: Update Makefiles (`update_makefiles.sh`)

**Script Location:** `server/modernization/installers/update_makefiles.sh`

**Changes Applied:**
1. **Remove STLPort References:**
   - Remove `STLDIR` variable definitions
   - Remove `-I$(STLDIR)` from include paths
   - Remove `-I/usr/include/STL` from include paths
   - Remove `-lstlport` from linker flags

2. **Add C++98 Standard:**
   - Add `-std=c++98` to `CCFLAGS` if not present
   - Exception: `SXml.cpp` needs C++11 (handled separately in Core/Makefile)

3. **Update MySQL Paths:**
   - Change `/usr/local/lib/mysql` → `/usr/lib/x86_64-linux-gnu`
   - Change `/usr/local/mysql/lib/mysql` → `/usr/lib/x86_64-linux-gnu`

4. **Remove Old GCC Paths:**
   - Remove `/usr/lib/gcc/i386-redhat-linux/4.1.1/` references

5. **Remove System Header Dependencies:**
   - Remove lines containing only system headers (iostream, cstddef, etc.)
   - Remove `stl/` references
   - Remove orphaned header dependency lines

**Files Affected:** All Makefiles in `src/` (500+ files)

---

### Step 1.2: Fix Dependencies (`fix_dependencies.sh`)

**Script Location:** `server/modernization/scripts/fix_dependencies.sh`

**Changes Applied:**
1. **Remove Orphaned Dependencies:**
   - Remove standalone backslashes (cause "missing separator" errors)
   - Remove lines with `/usr/include` paths
   - Remove lines with `/usr/lib` paths
   - Remove orphaned header names (ctime, stdarg.h, iosfwd, etc.)
   - Remove `using/` paths (STLPort references)
   - Remove STL container types as dependencies (slist, hash_map, etc.)

2. **Fix Continuation Lines:**
   - Fix broken continuation lines after removing system headers
   - Remove orphaned backslashes

**Files Affected:** All Makefiles in `src/` (500+ files)

---

### Step 1.3: Core/Makefile Special Case (Xerces-C 3.2 + C++11)

**File:** `src/Core/Makefile`

**Special Changes:**
1. **Xerces-C 3.2 Support:**
   - Add `XERCESINCDIR = /usr/include/xercesc` (or system xerces path)
   - Add `-I$(XERCESINCDIR)` to include paths
   - Add `-lxerces-c` to linker flags (if linking Core)

2. **SXml.cpp C++11 Compilation:**
   - Add special rule for `SXml.cpp` with `-std=c++11` flag:
     ```makefile
     SXml.o: SXml.cpp
         $(CXX) $(CCFLAGS) -std=c++11 $(INCLUDEDIR) -c SXml.cpp -o SXml.o
     ```

3. **Rename Local Xerces Directory (if exists):**
   - Temporarily rename `Core/xercesc/` directory during compilation
   - This prevents conflicts with system xerces headers

**Note:** Other files compile with C++98, only `SXml.cpp` needs C++11 for xerces-c 3.2 API.

---

## ✅ Phase 2: Source Code Fixes

### Step 2.1: DWORD Type Fix (64-bit Compatibility)

**Problem:** On 64-bit Linux, `unsigned long` is 8 bytes, but DWORD should be 4 bytes for binary file compatibility.

**Files to Fix:**

1. **`src/Core/types/SystemTypes.h`** (Line 50):
   ```cpp
   // BEFORE:
   typedef unsigned long DWORD;
   
   // AFTER:
   typedef unsigned int DWORD;
   ```

2. **`src/server/Timeval.h`** (Line 43):
   ```cpp
   // BEFORE:
   void getCurrentYearTime ( unsigned long int & currentYearTime );
   
   // AFTER:
   void getCurrentYearTime ( unsigned int & currentYearTime );
   ```

3. **`src/server/Timeval.cpp`** (Line 112):
   ```cpp
   // BEFORE:
   void getCurrentYearTime ( unsigned long int & currentYearTime ) { ... }
   
   // AFTER:
   void getCurrentYearTime ( unsigned int & currentYearTime ) { ... }
   ```

4. **`src/Core/SXml.h`:**
   - Remove duplicate `GetAttribute(DWORD&)` declaration (if exists)
   - Remove duplicate `AddAttribute(DWORD)` declaration (if exists)
   - Reason: DWORD is now `unsigned int`, so these conflict with existing `unsigned int` versions

5. **`src/Core/SXml.cpp`:**
   - Remove duplicate `GetAttribute(DWORD&)` implementation (if exists)
   - Remove duplicate `AddAttribute(DWORD)` implementation (if exists)

6. **`src/server/gameserver/GQuestGiveItemElement.cpp`** (Line 48):
   ```cpp
   // BEFORE:
   (DWORD)pPC->getZone()
   
   // AFTER:
   pPC->getZone()->getZoneID()
   ```
   Reason: Cannot cast 64-bit pointer to 32-bit DWORD; use zone ID instead.

---

### Step 2.2: Missing Standard Library Includes

**Files to Fix:**

1. **Core Files:**
   - `Core/Utility.h` - Add `<cstdlib>`, `<cstring>`
   - `Core/SocketInputStream.h` - Add `<cstring>`
   - `Core/SocketOutputStream.h` - Add `<cstring>`
   - `Core/FileAPI.cpp` - Add `<cstring>`
   - `Core/Datagram.cpp` - Add `<cstring>`
   - `Core/SerialDatagram.cpp` - Add `<cstring>`
   - `Core/DatagramSocket.cpp` - Add `<cstring>`
   - `Core/VSDateTime.cpp` - Add `<cstdlib>` (for `atoi()`)
   - `Core/PCItemInfo.h` - Add `<algorithm>` (for `std::find()`)
   - `Core/PetInfo.h` - Add `<algorithm>` (for `std::find()`)
   - `Core/SXml.cpp` - Change `<assert.h>` → `<cassert>`

2. **Server Files:**
   - `server/Profile.cpp` - Change `iomanip.h` → `<iomanip>`
   - `server/PacketProfile.cpp` - Change `iomanip.h` → `<iomanip>`
   - `server/chinabilling/CBillingInfo.h` - Add `<cstring>` (for `memset()`)

---

### Step 2.3: STLPort to Standard Library Migrations

**Strategy:**
- For **integer keys**: Use `<ext/hash_map>` with `__gnu_cxx::hash_map`
- For **string keys**: Use `<map>` with `std::map`
- For **slist**: Replace with `<list>` (C++98 compatible)

**Files to Fix:**

#### slist → list (9 files):
1. `Core/GuildInfo2.h`
2. `Core/Gpackets/GCWaitGuildList.h`
3. `Core/Gpackets/GCGuildMemberList.h`
4. `Core/Gpackets/GCActiveGuildList.h`
5. `Core/Gpackets/GCInstanceDoungeonResult.h`
6. `Core/Gpackets/GCShowWaitGuildInfo.h`
7. `Core/Spackets/SGGuildInfo.h`
8. `server/gameserver/PlayerCreature.h`
9. `server/gameserver/Tile.h`

#### hash_map → ext/hash_map (integer keys):
1. `Core/ManualDebug.h`
2. `server/GameWorldInfoManager.h`
3. `server/GameServerInfoManager.h`
4. `server/database/DatabaseManager.h`
5. `server/DBExecuteManager.h`
6. `server/gameserver/OptionInfo.h` (integer key maps only)
7. `server/gameserver/GamePlayer.h`
8. `server/gameserver/Sector.h`
9. `server/gameserver/CreatureManager.h`
10. `server/gameserver/Zone.h`
11. `server/gameserver/Party.h` (integer key maps only)
12. `server/loginserver/GameServerGroupInfoManager.h`
13. `server/loginserver/UserInfoManager.h`
14. `server/loginserver/ZoneGroupInfoManager.h`
15. `server/loginserver/ZoneInfoManager.h`

#### hash_map → std::map (string keys):
1. `Core/SXml.h`
2. `Core/Gpackets/GCNPCAskVariable.h`
3. `server/Profile.h` (string key maps only)
4. `server/PacketProfile.h`
5. `server/gameserver/OptionInfo.h` (string key maps only)
6. `server/gameserver/Party.h` (string key maps only)
7. `server/loginserver/ReconnectLoginInfoManager.h`

#### hash_set → ext/hash_set:
1. `Core/PacketIDSet.h` - Use `<ext/hash_set>` with `__gnu_cxx::hash_set`

---

### Step 2.4: Xerces-C 3.2 API Updates (SXml.cpp)

**File:** `src/Core/SXml.cpp`

**Changes Needed:**
1. **Update Includes:**
   ```cpp
   // BEFORE:
   #include "xercesc/util/XMLString.hpp"
   #include "xercesc/parsers/SAXParser.hpp"
   
   // AFTER:
   #include <xercesc/util/XMLString.hpp>
   #include <xercesc/parsers/SAXParser.hpp>
   ```

2. **Fix Assert Macro Conflict:**
   ```cpp
   // Before Xerces includes:
   #ifdef Assert
   #undef Assert
   #endif
   
   // Include Xerces headers
   #include <xercesc/...>
   ```

3. **Update API Calls:**
   - Remove `fgXercesDynamic` (deprecated)
   - Fix `getMessage()` return type
   - Update file stream comparisons

**Note:** This file must compile with `-std=c++11` (see Core/Makefile).

---

### Step 2.5: Deprecated API Fixes

1. **`server/updateserver/CURequestHandler.cpp`:**
   ```cpp
   // BEFORE:
   ifile.rdbuf()->fd()
   
   // AFTER:
   int fd = open(filename.c_str(), O_RDONLY);
   // ... use fd ...
   close(fd);
   ```
   Add `#include <fcntl.h>` and `#include <unistd.h>`

2. **Function Signature Fixes:**
   - `server/gameserver/Zone.h` - Fix duplicate parameter name in `transportItem()` (change second `y` to `cy`)

---

### Step 2.6: Statement.h const char* Fix

**Files:**
1. `server/database/Statement.h`
2. `server/database/Statement.cpp`
3. `server/theoneserver/Statement.h`
4. `server/theoneserver/Statement.cpp`

**Change:**
```cpp
// BEFORE:
void executeQuery(char* query);

// AFTER:
void executeQuery(const char* query);
```

**Reason:** Eliminates 50+ deprecated string literal conversion warnings.

---

## ✅ Phase 3: Build System Setup

### Step 3.1: Install Build Dependencies

```bash
sudo apt-get update
sudo apt-get install -y \
    build-essential \
    g++ \
    make \
    libmariadb-dev \
    libmariadb-dev-compat \
    libxerces-c-dev \
    lua5.1 \
    liblua5.1-0-dev \
    libicu-dev \
    libcurl4-openssl-dev \
    zlib1g-dev \
    libssl-dev \
    pkg-config
```

---

## 📋 Complete Checklist

### Pre-Build Steps:
- [ ] **Step 1.1:** Run `update_makefiles.sh` on all Makefiles
- [ ] **Step 1.2:** Run `fix_dependencies.sh` on all Makefiles
- [ ] **Step 1.3:** Verify Core/Makefile has xerces-c 3.2 and C++11 for SXml.cpp
- [ ] **Step 2.1:** Fix DWORD type definitions (6 files)
- [ ] **Step 2.2:** Add missing standard library includes (13+ files)
- [ ] **Step 2.3:** Migrate STLPort containers (30+ files)
- [ ] **Step 2.4:** Update SXml.cpp for xerces-c 3.2 (1 file)
- [ ] **Step 2.5:** Fix deprecated API usage (2+ files)
- [ ] **Step 2.6:** Fix Statement.h const char* (4 files)
- [ ] **Step 3.1:** Install build dependencies

### Build Steps:
- [ ] Build Core library: `cd src/Core && make clean && make -j16`
- [ ] Build packet libraries (Cpackets, Gpackets, Lpackets, Spackets)
- [ ] Build server libraries (ServerCore, Database, etc.)
- [ ] Build server binaries (loginserver, sharedserver, gameserver)

---

## 📝 Summary of Changes

### Makefiles:
- **500+ Makefiles** updated (STLPort removal, C++98 flag, MySQL paths)
- **Core/Makefile** special case (xerces-c 3.2, C++11 for SXml.cpp)

### Source Code:
- **DWORD Fix:** 6 files (unsigned long → unsigned int)
- **Missing Includes:** 13+ files (cstring, cstdlib, algorithm, etc.)
- **STLPort Migrations:** 30+ files (slist→list, hash_map→ext/hash_map/map)
- **Xerces-C 3.2:** 1 file (SXml.cpp, needs C++11)
- **Deprecated API:** 2+ files (rdbuf()->fd(), function signatures)
- **Statement.h:** 4 files (const char* instead of char*)

### Total Files Modified: **550+ files**

---

## ⚠️ Important Notes

1. **Korean Source Code:** The source code is in EUC-KR encoding with Korean comments - this is intentional, NOT corrupted.

2. **Build Order:** Core → Packet Libraries → Server Libraries → Server Binaries

3. **C++ Standard:** Most code is C++98, only SXml.cpp needs C++11 for xerces-c 3.2.

4. **DWORD Size:** Must be 4 bytes (unsigned int) for binary file compatibility (SMP files, etc.).

5. **Xerces-C Version:** System xerces-c 3.2 (not bundled xerces-c 2.8).

---

## 🚀 Automation Script

All these steps should be automated in a single script that:
1. Runs update_makefiles.sh
2. Runs fix_dependencies.sh
3. Applies all source code fixes
4. Verifies changes
5. Prepares for build

**This document serves as the complete reference for creating that automation script.**

---

**Last Updated:** January 2025  
**Status:** Complete Reference - Ready for Implementation

