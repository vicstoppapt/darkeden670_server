# Next Steps - Pending Modernization Tasks

**Created:** December 21, 2025  
**Status:** 📋 **PENDING** - Ready for branch-based development  
**Purpose:** Document all pending modernization tasks for future implementation

---

## 🎯 Overview

This document outlines the remaining modernization tasks to be completed after the current build is tested and committed to the main branch. These tasks will be implemented in a separate branch to maintain stability.

---

## 📋 Priority 1: Deprecated Header Migration

### Task: Migrate `ext/hash_map` → `std::unordered_map`

**Status:** 🔄 **PLANNED** - Ready for implementation  
**Estimated Time:** 30-60 minutes  
**Impact:** Removes 1,808 deprecation warnings

#### Scope
- **102 files** using `#include <ext/hash_map>`
- **100 files** with `using __gnu_cxx::hash_map;`
- **61 typedefs** using `hash_map`
- **~44 Makefiles** need C++11 upgrade (`-std=c++98` → `-std=c++11`)
- **1 core file** (`Core/HashString.h`) needs update

#### Implementation Plan

##### Phase 1: Automated Replacements (5-10 min)
1. Update all Makefiles:
   ```makefile
   # Change:
   CCFLAGS = -Wall -std=c++98 -c -g
   # To:
   CCFLAGS = -Wall -std=c++11 -c -g
   ```

2. Replace includes in all files:
   ```cpp
   // Change:
   #include <ext/hash_map>
   using __gnu_cxx::hash_map;
   // To:
   #include <unordered_map>
   using std::unordered_map;
   ```

3. Update `Core/HashString.h`:
   ```cpp
   // Change from __gnu_cxx::hash to std::hash
   #include <unordered_map>
   namespace std {
       template<> struct hash<std::string> {
           // ... existing implementation
       };
   }
   ```

##### Phase 2: Typedefs and Member Variables (10-15 min)
1. Update all typedefs:
   ```cpp
   // Change:
   typedef hash_map<GuildID_t, Guild*> HashMapGuild;
   typedef hash_map<GuildID_t, Guild*>::iterator HashMapGuildItor;
   // To:
   typedef std::unordered_map<GuildID_t, Guild*> HashMapGuild;
   typedef std::unordered_map<GuildID_t, Guild*>::iterator HashMapGuildItor;
   ```

2. Update member variable declarations:
   ```cpp
   // Change:
   hash_map<GuildID_t, Guild*> m_Guilds;
   // To:
   std::unordered_map<GuildID_t, Guild*> m_Guilds;
   ```

##### Phase 3: Testing (10-30 min)
1. Clean build with `-j16`
2. Verify all 3 servers compile successfully
3. Fix any C++11 compatibility issues
4. Final verification build

#### Files to Update

**Core Files:**
- `Core/HashString.h` - Update namespace and includes
- `Core/Makefile` - Update C++ standard

**Makefiles (~44 files):**
- All Makefiles in `Core/`, `Cpackets/`, `Gpackets/`, `Lpackets/`, `Spackets/`
- All Makefiles in `server/loginserver/`, `server/sharedserver/`, `server/gameserver/`
- All subdirectory Makefiles (skill, item, quest, etc.)

**Source Files (102 files):**
- All files with `#include <ext/hash_map>`
- All files with `using __gnu_cxx::hash_map;`
- All files with `hash_map` typedefs
- All files with `hash_map` member variables

#### Benefits
- ✅ Removes 1,808 deprecation warnings
- ✅ Uses standard C++11 containers (future-proof)
- ✅ Better performance (standard library optimizations)
- ✅ Cleaner build output

#### Risks
- ⚠️ C++11 upgrade may expose compatibility issues
- ⚠️ Requires full rebuild
- ⚠️ Need to verify all 102 files compile correctly

#### Rollback Plan
- Keep current branch as backup
- Can revert Makefile changes if issues arise
- `ext/hash_map` still works, just deprecated

---

## 📋 Priority 2: Additional Warning Cleanup

### Task: Fix Remaining Warnings

**Status:** 🔄 **PLANNED**  
**Estimated Time:** 20-40 minutes

#### Warnings to Address

1. **Misleading Indentation** (~5-10 warnings)
   - Files: `GCShowGuildJoin.cpp`, `GGServerChat.cpp`
   - Fix: Add braces or adjust indentation

2. **Overflow Warnings** (~1-2 warnings)
   - File: `GCUpdateWeekItemList.h`
   - Fix: Use appropriate type or cast

3. **Hidden Virtual Functions** (~3-5 warnings)
   - File: `PlayerManager.h`
   - Fix: Add `using` declarations

4. **Catch by Value** (~1-2 warnings)
   - File: `GameServerManager.cpp`
   - Fix: Catch by const reference

5. **Unused Variables** (~1-2 warnings)
   - File: `FriendManager.cpp`
   - Fix: Remove or use variables

#### Implementation
- Review each warning individually
- Apply appropriate fixes
- Verify no functional changes
- Test build

---

## 📋 Priority 3: Code Quality Improvements

### Task: Modernize Exception Handling

**Status:** 📝 **DOCUMENTED**  
**Estimated Time:** 1-2 hours

#### Scope
- Review all exception specifications (`throw()` clauses)
- Consider migrating to `noexcept` where appropriate (C++11)
- Ensure exception safety guarantees

#### Notes
- Current code uses C++98 exception specifications
- C++11 `noexcept` is more modern but requires careful migration
- Low priority - functional code works as-is

---

## 📋 Priority 4: Build System Improvements

### Task: Modernize Makefiles

**Status:** 📝 **DOCUMENTED**  
**Estimated Time:** 2-4 hours

#### Potential Improvements
1. **Parallel Build Optimization**
   - Verify optimal `-j` flag for system
   - Document recommended build flags

2. **Dependency Management**
   - Review and optimize dependency rules
   - Ensure proper rebuild triggers

3. **Build Scripts**
   - Create unified build script
   - Add build time tracking
   - Add error reporting improvements

4. **CMake Migration** (Future)
   - Consider migrating to CMake for better dependency management
   - Cross-platform support
   - Modern build system

---

## 📋 Priority 5: Client Version Management

### Task: Client Version Validation System

**Status:** 📝 **DOCUMENTED**  
**Estimated Time:** 30-60 minutes (when needed)  
**Priority:** Medium (only needed when updating client version)

#### Overview

The DarkEden v670 server validates client versions during the login handshake. The client must send a version number that exactly matches the value stored in the database, or the connection will be rejected.

#### How It Works

1. **Server-Side Validation:**
   - Location: `DK670_Source/server/dev-workstation/src/Core/Cpackets/CLVersionCheckHandler.cpp`
   - Database Query: `SELECT Version FROM ClientVersion` (from `DARKEDEN` database)
   - Current Database Value: `20170326` (stored in `ClientVersion` table)
   - Validation: Server compares database version with client-sent version
   - Result: Sends `LCVersionCheckOK` if match, `LCVersionCheckError` if mismatch

2. **Client-Side Version Source:**
   - **Production Mode:** Reads from version file (`FILE_INFO_VERSION`) - 4-byte binary integer
   - **Debug/Test Mode:** Hardcoded value `20170326` in `UIMessageManager.cpp` (line 2225)
   - Location: `DK670_Source/Client/dev-workstation/darkeden/Designed_Common/Project/Client/UIMessageManager.cpp`

3. **Validation Flow:**
   ```
   Client → Sends CLVersionCheck packet with version number
          ↓
   Login Server → Queries: SELECT Version FROM ClientVersion
          ↓
   Server compares: Database Version == Client Version?
          ↓
   If match → Send LCVersionCheckOK (allow login)
   If mismatch → Send LCVersionCheckError (reject login)
   ```

#### How to Update Client Version

**Option 1: Update Database (Recommended)**
```sql
-- Connect to MySQL
mysql -u elcastle -p DARKEDEN

-- Update the version in the database
UPDATE ClientVersion SET Version = 20250101;  -- Your new version number

-- Verify the update
SELECT Version FROM ClientVersion;
```

**Option 2: Update Client Code**
- File: `DK670_Source/Client/dev-workstation/darkeden/Designed_Common/Project/Client/UIMessageManager.cpp`
- Line 2225: Change `int version = 20170326;` to your new version
- Recompile the client

**Option 3: Update Version File (Production)**
- The client reads from `FILE_INFO_VERSION` (defined in `FileDef.inf`)
- Create/update this file with a 4-byte binary integer of your new version
- Format: Binary DWORD (32-bit unsigned integer)

#### Important Notes

1. **Version Format:** DWORD (32-bit unsigned integer), typically YYYYMMDD format (e.g., `20170326`)
2. **Synchronization:** Database version MUST match client version exactly
3. **Update Server:** Comment in code says: "Server's Version Field must always match UpdateServer"
4. **Multiple Clients:** All clients must use the same version number to connect
5. **Restart Required:** Login server should be restarted after database version change

#### Current Configuration

- **Database Version:** `20170326` (from `ClientVersion` table)
- **Client Hardcoded:** `20170326` (line 2225 in `UIMessageManager.cpp`)
- **Client File-Based:** Reads from `FILE_INFO_VERSION` if available

#### Files Involved

**Server:**
- `DK670_Source/server/dev-workstation/src/Core/Cpackets/CLVersionCheckHandler.cpp` - Version validation handler
- `DK670_Source/server/dev-workstation/src/Core/Cpackets/CLVersionCheck.h` - Packet definition
- `DK670_Source/server/dev-workstation/src/Core/Cpackets/CLVersionCheck.cpp` - Packet implementation
- Database: `DARKEDEN.ClientVersion` table

**Client:**
- `DK670_Source/Client/dev-workstation/darkeden/Designed_Common/Project/Client/UIMessageManager.cpp` - Version setting (line 2225)
- `FILE_INFO_VERSION` - Version file (if used in production)

#### Future Improvements

1. **Version Management Script:**
   - Create script to update both database and client code simultaneously
   - Validate version format before applying
   - Backup current version before update

2. **Version History:**
   - Track version changes in database
   - Log version mismatches for debugging

3. **Multiple Version Support:**
   - Support multiple client versions simultaneously
   - Gradual migration support

#### Testing Checklist

- [ ] Update database version
- [ ] Update client version (code or file)
- [ ] Restart login server
- [ ] Test client connection with matching version
- [ ] Test client connection with mismatched version (should fail)
- [ ] Verify error message is clear

---

## 📋 Priority 6: Documentation

### Task: Complete Modernization Documentation

**Status:** 📝 **IN PROGRESS**  
**Estimated Time:** 1-2 hours

#### Documentation Needed
1. **Migration Guide**
   - Document all changes made
   - Provide rollback procedures
   - List known issues and workarounds

2. **Build Instructions**
   - Update README with current build process
   - Document dependencies
   - Add troubleshooting section

3. **Code Style Guide**
   - Document coding standards
   - Provide examples
   - List best practices

---

## 🔄 Workflow for Implementation

### Recommended Branch Strategy

1. **Create Feature Branch**
   ```bash
   git checkout -b feature/hashmap-migration
   ```

2. **Implement Changes**
   - Follow phase-by-phase approach
   - Commit after each successful phase
   - Test after each phase

3. **Testing**
   - Full clean build
   - Verify all 3 servers compile
   - Run basic functionality tests
   - Check for regressions

4. **Merge Strategy**
   - Create pull request
   - Review changes
   - Merge to main after approval

### Testing Checklist

- [ ] All 3 servers build successfully
- [ ] No compilation errors
- [ ] No linker errors
- [ ] Warnings reduced (verify count)
- [ ] Binaries are valid ELF executables
- [ ] Basic server startup test
- [ ] Database connection test (if applicable)

---

## 📊 Current Status Summary

### ✅ Completed
- Fixed all compilation errors
- Fixed all linker errors
- Removed suppressors (as requested)
- Fixed string constant warnings (root cause)
- Fixed exception specifier errors
- All 3 servers build successfully
- Build is clean and functional

### 🔄 Pending
- Hash map migration (Priority 1)
- Additional warning cleanup (Priority 2)
- Code quality improvements (Priority 3)
- Build system improvements (Priority 4)
- Client version management (Priority 5) - Documented, ready when needed
- Documentation completion (Priority 6)

### 📈 Metrics
- **Current Warnings:** ~3,241 (1,808 from deprecated headers)
- **Target Warnings:** <100 (after Priority 1 & 2)
- **Build Time:** ~2-3 minutes with `-j16`
- **Success Rate:** 100% (all servers build

---

## 📝 Notes

- All changes should be tested incrementally
- Keep main branch stable
- Document any issues encountered
- Update this document as tasks are completed
- Consider performance impact of changes

---

## 🔗 Related Documents

- `BUILD_SUCCESS.md` - Current build status
- `HASH_SPECIALIZATION_DECISION.md` - Hash specialization approach
- `README.md` - Modernization overview
- `../ARCHITECTURE.md` - Server architecture documentation

---

**Last Updated:** December 22, 2025  
**Next Review:** After Priority 1 implementation

