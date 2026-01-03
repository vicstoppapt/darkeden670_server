# While Gameserver is Building - Preparation Checklist

**Date:** December 29, 2024  
**Status:** Gameserver building in background

---

## ✅ What We've Already Fixed

1. ✅ **Magazine.cpp SQL Query** - Fixed missing columns (`MaxBullets`, `MaxSilver`, `Vivid`, `GunType`)
2. ✅ **Trigger::setActions() Exception Handling** - Added outer try-catch to prevent crashes
3. ✅ **All Action Class noexcept Mismatches** - Fixed ~150+ Action classes
4. ✅ **Loginserver & Sharedserver Built** - Both servers compiled successfully
5. ✅ **Systemd Services Created** - Ready to install and run

---

## 🔧 Things to Do While Building

### 1. **Check Database Schema - VolumeType Column** ⚠️ CRITICAL

**Issue:** ~80+ item tables may be missing the `VolumeType` column, which will cause gameserver to fail loading items.

**Check if needed:**
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
mysql -u elcastle -pelca005 DARKEDEN -e "DESCRIBE WaterInfo;" | grep VolumeType
```

**If missing, run fix:**
```bash
./scripts/fix/fix_volumetype_column.sh
```

**Expected output:** Should show `VolumeType` column exists. If not, run the fix script.

---

### 2. **Verify Database Connection**

**Check MySQL is running:**
```bash
sudo systemctl status mysql
# or
sudo systemctl status mariadb
```

**Test database connection:**
```bash
mysql -u elcastle -pelca005 -h 127.0.0.1 DARKEDEN -e "SELECT COUNT(*) FROM MagazineInfo;"
```

**Expected:** Should return a number (count of magazine items), not an error.

---

### 3. **Check Zone Files (.smp files)**

**Check if zone files exist:**
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/data
ls -lh *.smp | wc -l
```

**Check for specific problematic zones:**
```bash
ls -lh castle_pentanus.smp castle_hexserius.smp 2>&1
```

**If missing/corrupted:**
- Server will log errors but continue
- Zones will be skipped (logged in `bin/zoneLoadError.txt`)
- Not critical for initial testing, but will need fixing later

---

### 4. **Verify Configuration Files**

**Check config files exist and have correct paths:**
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/conf

# Check loginserver.conf
grep "HomePath" loginserver.conf
# Should be: HomePath : /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation

# Check sharedserver.conf  
grep "HomePath" sharedserver.conf
# Should be: HomePath : /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin

# Check gameserver.conf
grep "HomePath" gameserver.conf
# Should be: HomePath : /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
```

**Check database credentials:**
```bash
grep -E "DB_HOST|DB_USER|DB_PASSWORD|DB_DB" *.conf
```

**Expected:** All should point to:
- `DB_HOST : 127.0.0.1`
- `DB_DB : DARKEDEN`
- `DB_USER : elcastle`
- `DB_PASSWORD : elca005`

---

### 5. **Prepare Log Directories**

**Ensure log directories exist:**
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
mkdir -p log bin
chmod 755 log bin
```

**Check existing logs for previous errors:**
```bash
tail -50 log/gameserver.log 2>/dev/null || echo "No previous gameserver.log"
tail -50 bin/DBError.log 2>/dev/null || echo "No previous DBError.log"
tail -50 bin/zoneLoadError.txt 2>/dev/null || echo "No previous zoneLoadError.txt"
```

---

### 6. **Verify Required Data Files**

**Check if data directory has required files:**
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/data
ls -d *.xml 2>/dev/null | head -5
ls -d *.smp 2>/dev/null | wc -l
ls -d *.ssi 2>/dev/null | wc -l
```

**Expected:** Should have XML config files and zone files (.smp, .ssi)

---

### 7. **Check System Resources**

**Verify enough disk space:**
```bash
df -h /mnt/c
```

**Check memory:**
```bash
free -h
```

**Expected:** Should have at least 2GB free disk space and 4GB+ RAM available

---

### 8. **Prepare GDB for Debugging**

**If gameserver crashes, you'll need GDB. Verify it's installed:**
```bash
which gdb
gdb --version
```

**If not installed:**
```bash
sudo apt-get update
sudo apt-get install -y gdb
```

---

### 9. **Review What to Watch For**

When gameserver finishes building and you start it, watch for these errors:

#### **SQL Errors (Most Likely First Issue):**
```
Stmt::EQ real Query Error : Unknown column 'VolumeType' in 'field list'
```
**Fix:** Run `./scripts/fix/fix_volumetype_column.sh`

#### **Exception Specification Violations:**
```
UNEXPECTED EXCEPTION OCCURED
```
**Status:** Should be fixed with Trigger::setActions() changes

#### **Missing Option Errors:**
```
Error : ׷ ɼ ܴ. (Cannot find option)
```
**Status:** Magazine.cpp should be fixed, but other item classes might have similar issues

#### **Zone File Errors:**
```
[ERROR] file does not exist : /path/to/zone.smp
[ERROR] Invalid version length in SMP file
```
**Action:** Logged but non-critical - server will continue

---

### 10. **Create Quick Test Script**

**Create a script to quickly test gameserver after build:**
```bash
cat > /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/test_gameserver.sh << 'EOF'
#!/bin/bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin

echo "Testing gameserver..."
echo "Make sure loginserver and sharedserver are running first!"
echo ""
echo "Starting gameserver with GDB..."
echo ""

gdb ./gameserver <<GDBEOF
set args -f ../conf/gameserver.conf
run
GDBEOF
EOF

chmod +x /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/test_gameserver.sh
```

---

## 📋 Priority Order

**Do these in order while waiting:**

1. **HIGH PRIORITY:**
   - ✅ Check VolumeType column (run fix if needed)
   - ✅ Verify database connection works
   - ✅ Check config file paths are correct

2. **MEDIUM PRIORITY:**
   - ✅ Verify log directories exist
   - ✅ Check zone files exist (at least some)
   - ✅ Prepare GDB for debugging

3. **LOW PRIORITY (Can do after first test):**
   - ⏳ Fix missing zone files
   - ⏳ Fix corrupted zone files
   - ⏳ Optimize database queries

---

## 🎯 After Build Completes

**Immediate next steps:**

1. **Verify gameserver binary exists:**
   ```bash
   ls -lh /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin/gameserver
   ```

2. **Start loginserver and sharedserver (if not already running):**
   ```bash
   sudo systemctl start darked-loginserver.service
   sudo systemctl start darked-sharedserver.service
   ```

3. **Test gameserver:**
   ```bash
   cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
   gdb ./gameserver
   (gdb) set args -f ../conf/gameserver.conf
   (gdb) run
   ```

4. **Watch for errors and share them!**

---

## 📝 Summary

**What's Fixed:**
- ✅ Magazine.cpp SQL query
- ✅ Trigger::setActions() exception handling  
- ✅ All Action class noexcept issues
- ✅ Loginserver & Sharedserver built

**What to Check:**
- ⚠️ VolumeType column in database (~80+ tables)
- ⚠️ Database connection
- ⚠️ Config file paths
- ⚠️ Zone files (optional for first test)

**What to Do After Build:**
- 🎯 Test gameserver startup
- 🎯 Capture any errors
- 🎯 Fix issues one by one

---

**The build is taking a while because gameserver is huge (~566 MB binary). This is normal!**

