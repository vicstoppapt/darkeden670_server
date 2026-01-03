# AI Handoff Document - Milestone 1: Build System Modernization

**Date:** December 21, 2025  
**Status:** ✅ **MILESTONE 1 COMPLETE**  
**Next Milestone:** MySQL 8 Migration & Authentication Modernization

---

## 📋 Executive Summary

This document serves as a handoff for future AI assistants or developers working on the DarkEden v670 server modernization project. Milestone 1 focused on successfully building all three server components (loginserver, sharedserver, gameserver) on modern Linux systems with zero compilation errors and zero linker errors.

**Key Achievement:** The server now builds successfully on Ubuntu 20.04/22.04/24.04 with modern GCC (9.x-13.x), replacing the original Ubuntu 14.04 + GCC 4.1.1 environment.

---

## ✅ What Has Been Completed (Milestone 1)

### 1. Build System Modernization

#### 1.1 Compilation Fixes
- **Fixed 100+ compilation errors** including:
  - Missing header files (copied from base `server/src/Core/` to `dev-workstation/src/Core/`)
  - Incomplete type errors (empty header files filled with correct content)
  - Looser exception specification errors (added `throw()` and `throw (ProtocolException, Error)` to all packet classes)
  - C++11 requirement for `SXml.cpp` (compiled with `-std=c++11` flag)
  - Sequence point warnings (separated increment operations)
  - Catch-by-value warnings (changed to catch by const reference)

#### 1.2 Linker Error Resolution
- **Fixed 200+ linker errors** including:
  - Missing object files added to Makefiles (`MenegrothDoungeonManager`, `ItemClassInfo`, `ThirdEnchantInfo`, etc.)
  - Missing skill/effect object files (100+ files added to `skill/Makefile`)
  - Empty `.cpp` files for Lpackets (copied implementations from base directory)
  - Vtable errors (fixed by providing complete implementations)
  - Multiple definition errors (`PetInfo::getItemObjectID()` duplicate removed)

#### 1.3 Library Integration
- **Xerces-C++ 3.2 Upgrade:**
  - Migrated from bundled xerces-c 2.8 to system xerces-c 3.2
  - Updated `SXml.cpp` to use system headers (`<xercesc/...>` instead of `"xercesc/..."`)
  - Removed deprecated API calls (`fgXercesDynamic`)
  - Fixed API differences (`getMessage()` return type, `ofstream` comparison)
  - Modified `Core/Makefile` to temporarily rename local `xercesc` directory during compilation

- **Modern Library Linking:**
  - Added `libcurl` support (for HTTP requests)
  - Added ICU libraries (`libicuuc`, `libicudata`, `libicui18n`)
  - Fixed linking order issues
  - Removed `-static` flag to allow dynamic linking where needed

#### 1.4 Cross-Server Compatibility
- **SharedServer Stubs:**
  - Created `PCFinderStub.cpp` for sharedserver (gameserver-specific class)
  - Added stub `Guild::addCurrentMember()` for sharedserver
  - Resolved undefined references while maintaining code separation

### 2. Warning Resolution (User Request: "Fix, Not Suppress")

#### 2.1 Deprecated String Literal Warnings
- **Root Cause Fix:** Updated `Statement` class signatures to accept `const char*` instead of `char*`
- **Files Modified:**
  - `server/database/Statement.h` and `Statement.cpp`
  - `server/theoneserver/Statement.h` and `Statement.cpp`
- **Result:** Eliminated 50+ warnings without suppressors

#### 2.2 Other Warning Fixes
- Hidden virtual function warnings (added `using` declarations)
- Sequence point warnings (separated operations)
- Catch-by-value warnings (catch by const reference)

#### 2.3 Remaining Warnings
- **~1800 `backward_warning.h` warnings** from `ext/hash_map` usage
- **Status:** Documented in `NEXT_STEPS_PENDING.md` for future migration to `std::unordered_map`
- **Impact:** Informational only, does not affect functionality

### 3. Build Infrastructure

#### 3.1 Build Scripts Created
- `dev-workstation/build.sh` - Main build script for all servers
- `dev-workstation/build_loginserver.sh` - Build loginserver only
- `dev-workstation/build_sharedserver.sh` - Build sharedserver only
- `dev-workstation/build_gameserver.sh` - Build gameserver only
- All scripts use single-threaded compilation for compatibility

#### 3.2 Startup Scripts Created
- `dev-workstation/start_loginserver.sh`
- `dev-workstation/start_sharedserver.sh`
- `dev-workstation/start_gameserver.sh`

#### 3.3 Configuration Files
- Updated `dev-workstation/conf/*.conf` files with correct paths
- Changed `HomePath` from `/home/darkeden/vs` to actual dev-workstation path
- Updated database IPs to `127.0.0.1` for local testing

### 4. Documentation & Organization

#### 4.1 Documentation Created
- `README.md` - Complete step-by-step guide (Steps 1-12)
- `ARCHITECTURE.md` - Complete system architecture documentation
- `dev-workstation/README_BUILD.md` - Detailed build instructions
- `modernization/docs/NEXT_STEPS_PENDING.md` - Future tasks (hash map migration)

#### 4.2 Setup Scripts & Guides
- `modernization/installers/setup_fresh_ubuntu.sh` - Fresh Ubuntu server setup
- `modernization/installers/setup_wsl.sh` - WSL setup script
- `modernization/installers/update_makefiles.sh` - Makefile updater
- `modernization/installers/install_lua.sh` - Lua installer
- `modernization/installers/FRESH_UBUNTU_SETUP_GUIDE.md` - Fresh Ubuntu guide
- `modernization/installers/WSL_QUICK_START.md` - WSL quick start
- `modernization/installers/WSL_SETUP.md` - WSL detailed setup

#### 4.3 Directory Structure Reorganization
- Moved all setup scripts to `modernization/installers/`
- Moved build documentation to `dev-workstation/`
- Kept only essential files in `server/` root (README.md, ARCHITECTURE.md)

### 5. Build Results

#### 5.1 Successful Builds
- **loginserver:** ✅ 101 MB binary, 0 errors, 0 linker errors
- **sharedserver:** ✅ 82 MB binary, 0 errors, 0 linker errors
- **gameserver:** ✅ 566 MB binary, 0 errors, 0 linker errors

#### 5.2 Build Environment
- **OS:** Ubuntu 20.04/22.04/24.04 (tested)
- **GCC:** 9.x - 13.x (compatible)
- **C++ Standard:** C++98 (with C++11 for `SXml.cpp`)
- **Libraries:** Modern system libraries (xerces-c 3.2, ICU, curl)

---

## 🔍 Technical Details for Future AI

### Code Structure Understanding

#### Packet System
- **Cpackets:** Client-to-Server packets (handlers in `Core/Cpackets/GS/`, `LS/`, `SS/`)
- **Gpackets:** Server-to-Client packets (in `Core/Gpackets/GS/`, `LS/`, `SS/`)
- **Lpackets:** Login server packets (in `Core/Lpackets/GS/`)
- **Spackets:** Shared server packets (in `Core/Spackets/GS/`)

#### Server Components
- **loginserver:** Authentication, character selection, server list
- **sharedserver:** Guild management, friend system, cross-server data
- **gameserver:** Main game logic, zones, combat, items, skills

#### Build Dependencies
```
gameserver depends on:
  - libCore.a
  - libGameServerPackets.a
  - libSharedServerPackets.a
  - libSkill.a
  - libItems.a
  - libQuest.a
  - libGameServerDatabase.a
  - libServerCore.a
  - libGameServerBilling.a
  - libDEScript.a
  - libWar.a
  - libCouple.a
  - libMission.a
  - libCTF.a
  - libGameServerCBilling.a
  - libxerces-c
  - libicuuc, libicudata, libicui18n
  - libcurl
  - libmysqlclient
  - liblua
  - libz, libssl, libcrypto

loginserver depends on:
  - libCore.a
  - libLoginServerPackets.a
  - libServerCore.a
  - libLoginServerDatabase.a
  - libLoginServerBilling.a
  - libLoginServerCBilling.a
  - libmysqlclient

sharedserver depends on:
  - libCore.a
  - libSharedServerPackets.a
  - libServerCore.a
  - libDatabase.a
  - libmysqlclient
```

### Key Files Modified

#### Core Files
- `Core/Makefile` - Added xerces-c 3.2 support, C++11 for SXml.cpp
- `Core/SXml.cpp` - Updated for xerces-c 3.2 API
- `Core/PetInfo.cpp` - Removed duplicate definition
- `Core/Gpackets/GS/GCPetInfo.cpp` - Commented out duplicate

#### Database Files
- `server/database/Statement.h` - Changed to `const char*`
- `server/database/Statement.cpp` - Updated implementation
- `server/theoneserver/Statement.h` - Changed to `const char*`
- `server/theoneserver/Statement.cpp` - Updated implementation

#### Makefiles
- `server/gameserver/Makefile` - Added missing object files, library linking
- `server/gameserver/skill/Makefile` - Added 100+ skill/effect object files
- `server/loginserver/Makefile` - Updated for modern libraries
- `server/sharedserver/Makefile` - Added stubs, fixed dependencies

#### Stub Files Created
- `server/sharedserver/PCFinderStub.cpp` - Stub for PCFinder class
- `server/sharedserver/Guild.h` - Added stub declaration
- `server/sharedserver/Guild.cpp` - Added stub implementation

### Build Process Flow

1. **Core Libraries** - Build `libCore.a` first
2. **Packet Libraries** - Build packet libraries (Cpackets, Gpackets, Lpackets, Spackets)
3. **Server-Specific Libraries** - Build server-specific libraries
4. **Server Binaries** - Link everything into final executables

### Known Limitations

1. **Hash Map Deprecation:** ~1800 warnings from `ext/hash_map` usage
   - **Solution:** Migrate to `std::unordered_map` (C++11)
   - **Documented in:** `NEXT_STEPS_PENDING.md`

2. **C++ Standard:** Most code uses C++98, only `SXml.cpp` uses C++11
   - **Future:** Consider full C++11 migration for hash map migration

3. **MySQL Version:** Currently tested with MySQL 5.7/MariaDB 10.x
   - **Next:** MySQL 8 migration (see Next Steps)

---

## 🚀 Next Steps (Milestone 2: MySQL 8 Migration)

### Critical: MySQL 8 Authentication Modernization

#### Problem Statement
The current codebase was written for MySQL 4.x/5.1, which used the `mysql_native_password` authentication plugin. MySQL 5.5+ introduced `sha256_password`, and MySQL 8.0+ uses `caching_sha2_password` by default. The old MySQL client library code may not handle these authentication methods correctly.

#### Required Changes

##### 1. Database Connection Code Updates

**Files to Investigate:**
- `server/database/Connection.h` and `Connection.cpp`
- `server/database/DatabaseManager.h` and `DatabaseManager.cpp`
- Any files that directly call MySQL C API functions

**Changes Needed:**
- Update `mysql_real_connect()` calls to handle new authentication
- Add support for `caching_sha2_password` authentication
- Update connection options/flags for MySQL 8 compatibility
- Handle SSL/TLS requirements if needed

**MySQL 8 Specific Requirements:**
```c
// May need to add connection options:
mysql_options(mysql, MYSQL_OPT_SSL_MODE, SSL_MODE_REQUIRED);
mysql_options(mysql, MYSQL_DEFAULT_AUTH, "mysql_native_password");
// OR update to support caching_sha2_password
```

##### 2. User Creation & Authentication

**Current Setup:**
```sql
CREATE USER 'elcastle'@'localhost' IDENTIFIED BY 'elca005';
```

**MySQL 8 Options:**
```sql
-- Option 1: Use mysql_native_password (backward compatible)
CREATE USER 'elcastle'@'localhost' IDENTIFIED WITH mysql_native_password BY 'elca005';

-- Option 2: Use caching_sha2_password (modern, requires code updates)
CREATE USER 'elcastle'@'localhost' IDENTIFIED WITH caching_sha2_password BY 'elca005';
ALTER USER 'elcastle'@'localhost' REQUIRE SSL;
```

**Recommendation:** Start with `mysql_native_password` for compatibility, then migrate to `caching_sha2_password` after code updates.

##### 3. SQL Mode Compatibility

**Current SQL Mode:**
```sql
SET GLOBAL sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
```

**MySQL 8 Considerations:**
- MySQL 8 has stricter default SQL modes
- May need to adjust `sql_mode` settings
- Test all database queries for compatibility

##### 4. Character Set & Collation

**Current:**
```sql
CREATE DATABASE DARKEDEN CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

**MySQL 8:**
- `utf8mb4` is default in MySQL 8
- `utf8mb4_unicode_ci` is still valid
- Consider `utf8mb4_0900_ai_ci` (MySQL 8 default) if no compatibility issues

##### 5. Deprecated Features

**MySQL 8 Removed:**
- `PASSWORD()` function (use `SHA2()` or authentication plugins)
- `ENUM` and `SET` with more than 255 members (if used)
- Some old SQL syntax

**Action Required:**
- Search codebase for deprecated MySQL functions
- Update SQL queries if needed

### Implementation Plan

#### Phase 1: Compatibility Testing
1. **Test Current Code with MySQL 8:**
   - Install MySQL 8.0
   - Create user with `mysql_native_password`
   - Test all three servers (loginserver, sharedserver, gameserver)
   - Document any connection/auth errors

2. **Identify Problem Areas:**
   - Connection failures
   - Authentication errors
   - Query execution errors
   - Character set issues

#### Phase 2: Code Updates
1. **Update Connection Code:**
   - Modify `Connection.cpp` to handle MySQL 8 authentication
   - Add connection options for MySQL 8
   - Test with both `mysql_native_password` and `caching_sha2_password`

2. **Update SQL Queries:**
   - Review all SQL queries for MySQL 8 compatibility
   - Update deprecated functions
   - Test query execution

3. **Update Setup Scripts:**
   - Modify `setup_fresh_ubuntu.sh` to install MySQL 8
   - Update user creation to use appropriate authentication plugin
   - Update SQL mode configuration

#### Phase 3: Testing & Validation
1. **Full Server Test:**
   - Start all three servers
   - Test login flow
   - Test database operations (save/load character, guild operations, etc.)
   - Verify no data corruption

2. **Performance Testing:**
   - Compare MySQL 5.7 vs MySQL 8 performance
   - Monitor connection pool behavior
   - Check query execution times

#### Phase 4: Documentation
1. **Update Documentation:**
   - Update `README.md` with MySQL 8 setup instructions
   - Document authentication plugin choices
   - Add troubleshooting section for MySQL 8 issues

### Files to Focus On

**Priority 1 (Critical):**
- `server/database/Connection.cpp` - Core connection logic
- `server/database/DatabaseManager.cpp` - Database manager
- Any files using `mysql_real_connect()`, `mysql_options()`

**Priority 2 (Important):**
- All SQL query execution files
- User creation scripts
- Setup scripts

**Priority 3 (Documentation):**
- `README.md`
- `modernization/installers/FRESH_UBUNTU_SETUP_GUIDE.md`
- `modernization/docs/` - Create MySQL 8 migration guide

### Testing Checklist

- [ ] MySQL 8.0 installed and running
- [ ] Database created with correct character set
- [ ] User created with appropriate authentication plugin
- [ ] loginserver connects successfully
- [ ] sharedserver connects successfully
- [ ] gameserver connects successfully
- [ ] Login flow works end-to-end
- [ ] Character save/load works
- [ ] Guild operations work
- [ ] Friend system works
- [ ] All database queries execute successfully
- [ ] No authentication errors in logs
- [ ] Performance is acceptable

---

## 📝 Additional Future Work

### Hash Map Migration (Documented in NEXT_STEPS_PENDING.md)
- Migrate from `ext/hash_map` to `std::unordered_map`
- Update C++ standard to C++11 project-wide
- Estimated time: 30-60 minutes

### Code Quality Improvements
- Address remaining minor warnings
- Modern C++ features (smart pointers, range-based for loops)
- `const` correctness improvements

### Build System Improvements
- Consider CMake migration for better cross-platform support
- Dependency management improvements

---

## 🔑 Key Insights for Future AI

### What Worked Well
1. **Systematic Error Resolution:** Fixed errors in order (compilation → linker → warnings)
2. **Root Cause Fixes:** Fixed at the source (e.g., `Statement` signatures) rather than suppressing
3. **Documentation:** Comprehensive documentation helps future work
4. **Incremental Testing:** Built and tested each server component separately

### What to Watch Out For
1. **Path Dependencies:** Scripts assume specific directory structure
2. **Library Versions:** xerces-c 3.2 API differences required careful handling
3. **Cross-Server Dependencies:** Sharedserver needs stubs for gameserver-specific code
4. **MySQL Compatibility:** Old MySQL code may not work with MySQL 8 without updates

### Important Notes
- **Never suppress warnings without fixing root cause** (user requirement)
- **Test each server component separately** before full integration
- **Document all changes** for future reference
- **Keep backward compatibility** where possible

---

## 📚 Reference Documents

- `README.md` - Complete setup guide
- `ARCHITECTURE.md` - System architecture
- `dev-workstation/README_BUILD.md` - Build instructions
- `modernization/docs/NEXT_STEPS_PENDING.md` - Hash map migration plan
- `modernization/installers/` - Setup scripts and guides

---

## 🎯 Success Criteria for Milestone 2

- ✅ All three servers connect to MySQL 8.0 successfully
- ✅ No authentication errors
- ✅ All database operations work correctly
- ✅ Performance is acceptable (no degradation)
- ✅ Documentation updated for MySQL 8
- ✅ Setup scripts support MySQL 8 installation

---

**Document Version:** 1.0  
**Last Updated:** December 21, 2025  
**Next Review:** After MySQL 8 migration completion

---

## 💬 Notes for Future AI

When working on MySQL 8 migration:

1. **Start with compatibility mode:** Use `mysql_native_password` first to ensure everything works
2. **Test incrementally:** Test each server component separately
3. **Check logs carefully:** MySQL 8 may produce different error messages
4. **Update setup scripts:** Ensure new installations use MySQL 8 correctly
5. **Document authentication choice:** Explain why `mysql_native_password` vs `caching_sha2_password` was chosen
6. **Consider security:** Modern authentication is more secure, but requires code updates

Good luck with Milestone 2! 🚀

