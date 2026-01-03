# Quick Start Guide

## 📖 Read First

1. **[FILE_TYPES.md](FILE_TYPES.md)** ⭐ - Understand file types and build process
2. **[Build Guide](guides/BUILD.md)** - Compile the server
3. **[Server Startup](guides/SERVER_STARTUP_ORDER.md)** - Start servers

---

## 🚀 Quick Commands

### **Build Server**
```bash
cd server/dev-workstation
./scripts/build/build.sh all
```

### **Start Servers (in order)**
```bash
# Terminal 1
./scripts/start/start_loginserver.sh

# Terminal 2 (wait 5 seconds)
./scripts/start/start_sharedserver.sh

# Terminal 3 (wait 5 seconds)
./scripts/start/start_gameserver.sh
```

### **Check Status**
```bash
./scripts/diagnose/check_server_status.sh
```

---

## 📚 Documentation

- **Main Index:** [README.md](../README.md)
- **Complete Docs:** [docs/INDEX.md](INDEX.md)
- **Directory Structure:** [DIRECTORY_STRUCTURE.md](../DIRECTORY_STRUCTURE.md)

---

**See [README.md](../README.md) for complete navigation.**

