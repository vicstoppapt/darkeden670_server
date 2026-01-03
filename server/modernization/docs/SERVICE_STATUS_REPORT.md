# Service Status Report - Auto-Start Services

**Date:** December 30, 2024  
**Status:** Services are running, but using dev-workstation binaries/configs

---

## 🔍 Current Status

### **Services Installed:**
- ✅ `darked-loginserver.service` - **ENABLED** (auto-starts on boot)
- ✅ `darked-sharedserver.service` - **ENABLED** (auto-starts on boot)

### **Service Status:**
- ✅ Both services are **ACTIVE** and **RUNNING**
- ✅ Both services are **ENABLED** (will start automatically when WSL boots)

---

## 📍 Current Configuration

### **Login Server Service:**
- **Binary:** `/mnt/c/games/DarkEdenv670/server/dev-workstation/bin/loginserver`
- **Config:** `/mnt/c/games/DarkEdenv670/server/dev-workstation/conf/loginserver.conf`
- **Log:** `/mnt/c/games/DarkEdenv670/server/dev-workstation/log/loginserver.log`
- **Status:** ✅ Running correctly

### **Shared Server Service:**
- **Binary:** `/mnt/c/games/DarkEdenv670/server/dev-workstation/bin/sharedserver`
- **Config:** `/mnt/c/games/DarkEdenv670/server/dev-workstation/conf/sharedserver.conf`
- **Log:** `/mnt/c/games/DarkEdenv670/server/dev-workstation/log/sharedserver.log`
- **Status:** ✅ Running correctly

---

## ⚠️ Issues Found

### **1. Using Dev-Workstation Instead of Production**

**Problem:** Services are configured to use:
- Dev-workstation binaries (not production)
- Dev-workstation configs (not production)

**Impact:**
- Different configuration files (IPs, paths, etc.)
- May have different settings than production environment
- Dev-workstation configs may not be suitable for production use

### **2. Version Mismatch**

**Login Server:**
- ✅ Dev and Prod binaries are **IDENTICAL** (same MD5 hash)
- No action needed

**Shared Server:**
- ⚠️ Dev binary is **NEWER** than Prod binary
- Dev: `64cd5f85...` (Dec 30 22:10)
- Prod: `1916c44d...` (Dec 30 20:57)
- **Action:** Deploy newer sharedserver to production

---

## 🔧 Recommendations

### **Option 1: Keep Using Dev-Workstation (Current Setup)**

**Pros:**
- Already working
- Uses latest binaries
- Easy to update (just rebuild in dev-workstation)

**Cons:**
- Dev configs may not match production requirements
- Mixing dev and prod environments

**If keeping this setup:**
- Ensure dev-workstation configs are correct for your use case
- Update sharedserver in dev-workstation if needed

### **Option 2: Switch to Production Binaries/Configs (Recommended)**

**Pros:**
- Clear separation between dev and prod
- Production configs are properly configured
- Better for production deployment

**Cons:**
- Need to update service files
- Need to deploy binaries to production first

**To switch to production:**
1. Deploy latest binaries to production
2. Update service files to point to production paths
3. Restart services

---

## 📝 Service File Locations

**Installed Services:**
- `/etc/systemd/system/darked-loginserver.service`
- `/etc/systemd/system/darked-sharedserver.service`

**Source Service Files:**
- `server/modernization/dev-workstation-scripts/services/darked-loginserver.service`
- `server/modernization/dev-workstation-scripts/services/darked-sharedserver.service`

---

## 🔄 How to Update Services

### **To Update Service Files:**

1. **Edit service files:**
   ```bash
   sudo nano /etc/systemd/system/darked-loginserver.service
   sudo nano /etc/systemd/system/darked-sharedserver.service
   ```

2. **Change paths from dev-workstation to production:**
   - Change `dev-workstation` to `prod-environment/darkeden/vs`
   - Update binary paths
   - Update config paths
   - Update log paths

3. **Reload systemd:**
   ```bash
   sudo systemctl daemon-reload
   ```

4. **Restart services:**
   ```bash
   sudo systemctl restart darked-loginserver.service
   sudo systemctl restart darked-sharedserver.service
   ```

### **To Check Service Status:**
```bash
sudo systemctl status darked-loginserver.service
sudo systemctl status darked-sharedserver.service
```

### **To View Logs:**
```bash
# Login Server
tail -f /mnt/c/games/DarkEdenv670/server/dev-workstation/log/loginserver.log

# Shared Server
tail -f /mnt/c/games/DarkEdenv670/server/dev-workstation/log/sharedserver.log
```

### **To Stop Services:**
```bash
sudo systemctl stop darked-sharedserver.service  # Stop shared first
sudo systemctl stop darked-loginserver.service   # Then login
```

### **To Start Services:**
```bash
sudo systemctl start darked-loginserver.service   # Start login first
sleep 5
sudo systemctl start darked-sharedserver.service   # Then shared
```

### **To Disable Auto-Start:**
```bash
sudo systemctl disable darked-loginserver.service
sudo systemctl disable darked-sharedserver.service
```

### **To Enable Auto-Start:**
```bash
sudo systemctl enable darked-loginserver.service
sudo systemctl enable darked-sharedserver.service
```

---

## ✅ Verification Checklist

- [x] Services are installed
- [x] Services are enabled (auto-start on boot)
- [x] Services are running
- [x] Login server binary is up-to-date
- [ ] Shared server binary needs deployment to production
- [ ] Service files point to correct environment (dev vs prod)
- [ ] Config files match intended environment
- [ ] Logs show no errors

---

## 📊 Summary

**Current State:**
- ✅ Services are working correctly
- ✅ Auto-start is enabled
- ⚠️ Using dev-workstation instead of production
- ⚠️ Shared server in dev is newer than prod

**Recommendation:**
1. Deploy latest sharedserver to production
2. Decide whether to keep dev-workstation setup or switch to production
3. If switching to production, update service files accordingly

---

**Last Updated:** December 30, 2024

