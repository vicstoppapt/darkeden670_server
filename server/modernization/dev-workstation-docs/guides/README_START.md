# How to Start Dev Server

Quick guide to start the development server.

---

## 🚀 Quick Start

### **Start All Servers**
```bash
cd DK670_Source/server/dev-workstation
./start
```

This starts all three servers together in one terminal:
1. **Shared Server** (port 9977)
2. **Login Server** (port 9999)  
3. **Game Server** (port 9998)

### **Stop All Servers**
```bash
./stop
```

---

## 📁 Configuration Files

Config files are in `dev-workstation/conf/`:
- `gameserver.conf` - Game server config
- `loginserver.conf` - Login server config
- `sharedserver.conf` - Shared server config

**Config paths:**
- `HomePath` is set to `/mnt/c/games/darkedenv670/dk670_source/server/dev-workstation` (WSL path)
- All IPs are set to `127.0.0.1` for local testing

---

## 🔍 Check Server Status

```bash
ps aux | grep -E "gameserver|loginserver|sharedserver"
```

### **Check Ports**
```bash
netstat -tuln | grep -E "9999|9998|9997|9977"
```

### **View Logs**
```bash
tail -f log/loginserver.log
tail -f log/sharedserver.log
tail -f log/gameserver.log
tail -f bin/ExceptionTrace.log
```

---

## 📝 Alternative: Start Servers Individually

If you need to start servers separately (for debugging):

```bash
# Terminal 1: Shared Server
cd dev-workstation/bin
./sharedserver -f ../conf/sharedserver.conf

# Terminal 2: Login Server (wait 5 seconds)
cd dev-workstation/bin
./loginserver -f ../conf/loginserver.conf

# Terminal 3: Game Server (wait 5 seconds)
cd dev-workstation/bin
./gameserver -f ../conf/gameserver.conf
```

Or use the individual start scripts:
```bash
./scripts/start/start_sharedserver.sh
./scripts/start/start_loginserver.sh
./scripts/start/start_gameserver.sh
```

---

## ⚙️ Configuration

### **Dev Config Location**
- Config files: `dev-workstation/conf/`
- Configs use WSL paths: `/mnt/c/games/darkedenv670/...`
- All IPs: `127.0.0.1` (localhost)

### **Production Config Location**
- Config files: `prod-environment/darkeden/vs/conf/`
- Configs use production paths: `/home/darkeden/vs`
- IPs: Production IPs (e.g., `192.168.0.19`)

---

**Last Updated:** December 2024

