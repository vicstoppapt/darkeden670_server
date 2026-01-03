# DarkEden Server - Current Debug Status

**Date:** December 29, 2024  
**Status:** Ready for GDB debugging session

---

## 📋 Project Overview

This is a DarkEden v670 game server modernization project. The server consists of three components:
1. **loginserver** - Player authentication and server list
2. **sharedserver** - Guilds, friends, cross-server data
3. **gameserver** - Main game logic engine

---

## 🔍 Known Issues from Previous Work

### 1. **Magazine.cpp SQL Query Mismatch** ⚠️ CRITICAL
**Location:** `src/server/gameserver/item/Magazine.cpp` line 239

**Problem:** The SQL query is missing columns that the code tries to read:
- Query selects: `ItemType, Name, EName, Price, VolumeType, Volume, Weight, Ratio, ItemLevel` (9 columns)
- Code reads: 12 columns including `MaxBullets`, `MaxSilver`, `Vivid`, `GunType` (lines 259-262)

**Impact:** Will cause "Cannot find option" or SQL column mismatch errors when loading Magazine items.

**Fix Needed:** Add missing columns to SELECT query:
```sql
SELECT ItemType, Name, EName, Price, VolumeType, Volume, Weight, Ratio, ItemLevel, MaxBullets, MaxSilver, Vivid, GunType FROM MagazineInfo
```

### 2. **Build Status** (from BUILD_STATUS.md)
- ⚠️ Some linking errors reported (pre-existing, not database-related)
- ✅ Database modernization work completed
- ✅ DWORD size fix applied (unsigned long → unsigned int)

### 3. **Database Schema Issues** (from CONSOLE_OUTPUT_ANALYSIS.md)
- ⚠️ Missing `VolumeType` column in ~80+ tables (fix script available)
- ⚠️ Missing/corrupted zone files (.smp files)
- ⚠️ Zones 1205 and 1206 not loading (corrupted .smp files)

### 4. **Startup Sequence**
- ✅ Must start in order: loginserver → sharedserver → gameserver
- ⚠️ MySQL connection timeouts after initialization
- ⚠️ Servers exit with "Server shutdown in progress" errors

---

## 🚀 How to Start Servers for Debugging

### Option 1: Using Startup Scripts
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation

# Terminal 1
./scripts/start/start_loginserver.sh

# Terminal 2 (wait 5 seconds)
./scripts/start/start_sharedserver.sh

# Terminal 3 (wait 5 seconds)
./scripts/start/start_gameserver.sh
```

### Option 2: Manual Start (Better for GDB)
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin

# Terminal 1 - Login Server
./loginserver -f ../conf/loginserver.conf

# Terminal 2 - Shared Server (wait 5 seconds)
./sharedserver -f ../conf/sharedserver.conf

# Terminal 3 - Game Server with GDB
gdb ./gameserver
(gdb) set args -f ../conf/gameserver.conf
(gdb) run
```

### Option 3: GDB with Core Dump
```bash
# If server crashes, analyze core dump:
gdb ./gameserver core
(gdb) bt          # Show backtrace
(gdb) info registers
(gdb) list        # Show code around crash
```

---

## 📁 Key Files and Locations

### Server Binaries
- `bin/loginserver` - Login server executable
- `bin/sharedserver` - Shared server executable  
- `bin/gameserver` - Game server executable

### Configuration Files
- `conf/loginserver.conf` - Login server config
- `conf/sharedserver.conf` - Shared server config
- `conf/gameserver.conf` - Game server config

### Log Files
- `log/loginserver.log` - Login server logs
- `log/sharedserver.log` - Shared server logs
- `log/gameserver.log` - Game server logs
- `log/instant.log` - Crash/error logs
- `bin/DBError.log` - Database errors
- `bin/zoneLoadError.txt` - Zone loading errors

### Source Code
- `src/server/gameserver/` - Game server source
- `src/server/loginserver/` - Login server source
- `src/server/sharedserver/` - Shared server source

---

## 🐛 Common Error Patterns to Watch For

### 1. SQL Query Errors
```
Stmt::EQ real Query Error : Unknown column 'X' in 'field list'
virtual void [Table]InfoManager::load() : SQLQueryException
```
**Action:** Check SQL query matches database schema

### 2. Zone File Errors
```
[ERROR] file does not exist : /path/to/zone.smp
[ERROR] Invalid version length in SMP file
```
**Action:** Check zone files exist and are not corrupted

### 3. Database Connection Errors
```
SQLQueryException : Server shutdown in progress
```
**Action:** Check MySQL is running, connection pool settings

### 4. Memory Errors
```
munmap_chunk(): invalid pointer
Segmentation fault
```
**Action:** Use GDB to get backtrace, check for null pointers

### 5. Missing Option Errors
```
Error : ׷ ɼ ܴ. (Cannot find option)
```
**Action:** Check SQL query includes all required columns

---

## 🔧 Quick Fixes Available

### Fix VolumeType Column (if needed)
```bash
./scripts/fix/fix_volumetype_column.sh
```

### Check Database Connection
```bash
./scripts/diagnose/check_mysql_connection.sh
```

### Check Server Status
```bash
./scripts/diagnose/check_server_status.sh
```

---

## 📝 Debugging Checklist

When you start the server and get errors:

1. **Note the exact error message** - Copy/paste it
2. **Check which server** - loginserver, sharedserver, or gameserver?
3. **Check the log files** - Look in `log/` directory
4. **Check database** - Is MySQL running? Are tables correct?
5. **Use GDB** - If crash, run with GDB to get backtrace
6. **Check startup order** - Are servers started in correct sequence?

---

## 🎯 Immediate Action Items

1. **Fix Magazine.cpp SQL query** (see issue #1 above)
2. **Start servers and capture errors**
3. **Use GDB to debug crashes**
4. **Check database schema matches code expectations**

---

## 📚 Documentation Reference

- **Main README:** `README.md`
- **Build Guide:** `docs/guides/BUILD.md`
- **Startup Guide:** `docs/guides/SERVER_STARTUP_ORDER.md`
- **Troubleshooting:** `docs/troubleshooting/CONSOLE_OUTPUT_ANALYSIS.md`
- **Database:** `database_migration/README.md`

---

**Ready for debugging session!** Start the servers and share the errors you encounter.

