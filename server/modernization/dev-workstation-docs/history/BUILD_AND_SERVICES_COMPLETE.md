# Build and Services Setup - Complete ✅

**Date:** December 29, 2024  
**Status:** Loginserver and Sharedserver built successfully and ready for service installation

---

## ✅ Build Results

### Loginserver
- **Status:** ✅ Built successfully
- **Size:** 112 MB
- **Location:** `bin/loginserver`
- **Build Command:** `make -j16 allloginserver` (using parallel compilation)

### Sharedserver
- **Status:** ✅ Built successfully  
- **Size:** 91 MB
- **Location:** `bin/sharedserver`
- **Build Command:** `make -j16 allsharedserver` (using parallel compilation)

---

## 📝 Build Configuration

**Important:** All builds now use `-j16` for parallel compilation as requested. This has been updated in:
- `scripts/build/build_loginserver.sh`
- `scripts/build/build_sharedserver.sh`

**Note:** The build scripts have been updated to use `-j16` for faster compilation. Keep this in mind for future builds.

---

## 🔧 Systemd Services Setup

### Service Files Location
- `scripts/services/darked-loginserver.service`
- `scripts/services/darked-sharedserver.service`

### Installation Script
- `scripts/services/install_services.sh` - Automated installation script

---

## 🚀 Installing Services

### Step 1: Install Services
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
sudo ./scripts/services/install_services.sh
```

This script will:
1. ✅ Verify binaries exist
2. ✅ Make binaries executable
3. ✅ Copy service files to `/etc/systemd/system/`
4. ✅ Reload systemd daemon
5. ✅ Optionally enable services for boot (your choice)

---

## 🎮 Starting Services

### Start Login Server (FIRST)
```bash
sudo systemctl start darked-loginserver.service
```

### Check Login Server Status
```bash
sudo systemctl status darked-loginserver.service
```

### Wait 5-10 seconds, then start Shared Server (SECOND)
```bash
sudo systemctl start darked-sharedserver.service
```

### Check Shared Server Status
```bash
sudo systemctl status darked-sharedserver.service
```

---

## 📊 Monitoring Services

### View Logs (Real-time)
```bash
# Login Server
sudo journalctl -u darked-loginserver.service -f

# Shared Server
sudo journalctl -u darked-sharedserver.service -f
```

### View Log Files Directly
```bash
# Login Server
tail -f log/loginserver.log

# Shared Server
tail -f log/sharedserver.log
```

### Check if Services are Running
```bash
ps aux | grep -E 'loginserver|sharedserver' | grep -v grep
```

### Check Ports are Listening
```bash
# Login Server (port 9999)
ss -tuln | grep 9999

# Shared Server (port 9977)
ss -tuln | grep 9977
```

---

## 🛑 Stopping Services

**IMPORTANT:** Stop in reverse order!

### Stop Shared Server (FIRST)
```bash
sudo systemctl stop darked-sharedserver.service
```

### Stop Login Server
```bash
sudo systemctl stop darked-loginserver.service
```

---

## ⚙️ Service Configuration

### Service Files Location
- `/etc/systemd/system/darked-loginserver.service`
- `/etc/systemd/system/darked-sharedserver.service`

### Current User
- Services run as user: `vicstoppa`
- If you need to change this, edit the service files and run:
  ```bash
  sudo systemctl daemon-reload
  ```

### Service Dependencies
- **darked-loginserver:** Starts after MySQL and network
- **darked-sharedserver:** Requires darked-loginserver to be running

---

## 🎯 Next Steps

Once both services are running:

1. ✅ **Verify both services are running:**
   ```bash
   sudo systemctl status darked-loginserver.service
   sudo systemctl status darked-sharedserver.service
   ```

2. ✅ **Check logs for any errors:**
   ```bash
   sudo journalctl -u darked-loginserver.service -n 50
   sudo journalctl -u darked-sharedserver.service -n 50
   ```

3. ✅ **Start gameserver:**
   ```bash
   cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
   ./gameserver -f ../conf/gameserver.conf
   ```
   
   Or with GDB for debugging:
   ```bash
   gdb ./gameserver
   (gdb) set args -f ../conf/gameserver.conf
   (gdb) run
   ```

---

## 🔍 Troubleshooting

### Service fails to start
1. Check logs: `sudo journalctl -u darked-loginserver.service -n 50`
2. Verify config file exists and is readable
3. Check database connectivity
4. Verify binary has execute permissions

### Port already in use
```bash
# Find process using port
sudo lsof -i :9999  # for loginserver
sudo lsof -i :9977  # for sharedserver

# Kill process if needed
sudo kill -9 <PID>
```

### Database connection errors
1. Verify MySQL is running: `sudo systemctl status mysql`
2. Check database credentials in config files
3. Test connection: `mysql -h 127.0.0.1 -u elcastle -p DARKEDEN`

---

## 📚 Related Documentation

- **Service Management:** `docs/guides/SERVICE_MANAGEMENT.md`
- **Server Startup Order:** `docs/guides/SERVER_STARTUP_ORDER.md`
- **Build Guide:** `docs/guides/BUILD.md`
- **Current Debug Status:** `CURRENT_DEBUG_STATUS.md`

---

**Ready to start services and test gameserver!** 🚀

