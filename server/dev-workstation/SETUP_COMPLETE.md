# Dev Workstation Setup - Complete ✅

**Date:** January 2025  
**Status:** ✅ Structure setup complete (build not executed)

---

## ✅ Completed Setup

### 1. Directory Structure Created
- ✅ `bin/` - For compiled executables
- ✅ `lib/` - For static libraries (.a files)
- ✅ `log/` - For runtime log files
- ✅ `temp/` - For temporary files
- ✅ `src/` - Source code (cleaned of build artifacts)
- ✅ `data/` - Game data files (already present)
- ✅ `script/` - Lua scripts (already present)
- ✅ `conf/` - Configuration files (created/updated)

### 2. Source Code Cleaned
- ✅ Removed all `.o` files (object files)
- ✅ Removed build artifacts (GTAGS, GRTAGS, GSYMS, etc.)
- ✅ Removed backup files (`.bak`, `~`, `#*#`)
- ✅ Source code preserved (EUC-KR encoding with Korean comments)

### 3. Configuration Files Created

#### Local WSL Development (`dev-workstation/conf/`)
- ✅ `gameserver.conf` - Paths point to `/mnt/c/games/DarkEdenv670/server/dev-workstation`
- ✅ `loginserver.conf` - Paths point to `/mnt/c/games/DarkEdenv670/server/dev-workstation`
- ✅ `sharedserver.conf` - Paths point to `/mnt/c/games/DarkEdenv670/server/dev-workstation/bin`

#### Docker Deployment (`docker/*/conf/`)
- ✅ `docker/loginserver/conf/loginserver.conf` - Paths point to `/home/darkeden/vs`
- ✅ `docker/sharedserver/conf/sharedserver.conf` - Paths point to `/home/darkeden/vs/bin`
- ✅ `docker/gameserver/conf/gameserver.conf` - Paths point to `/home/darkeden/vs`

### 4. Startup Scripts Created
- ✅ `start_loginserver.sh` - Start login server (local WSL)
- ✅ `start_sharedserver.sh` - Start shared server (local WSL)
- ✅ `start_gameserver.sh` - Start game server (local WSL)

### 5. Documentation Updated
- ✅ `README.md` - Updated with new structure and instructions

---

## 📁 Final Structure

```
server/dev-workstation/
├── src/                    # Source code (clean, no build artifacts)
├── bin/                    # [Empty - will contain executables after build]
├── lib/                    # [Empty - will contain .a files after build]
├── data/                   # Game data files
├── script/                 # Lua scripts
├── conf/                   # Config files (local WSL paths)
│   ├── gameserver.conf
│   ├── loginserver.conf
│   └── sharedserver.conf
├── log/                    # [Empty - runtime logs]
├── temp/                   # [Empty - temp files]
├── start_loginserver.sh    # Startup script
├── start_sharedserver.sh   # Startup script
├── start_gameserver.sh     # Startup script
├── README.md               # Documentation
└── SETUP_COMPLETE.md       # This file

server/docker/
├── loginserver/
│   └── conf/
│       └── loginserver.conf    # Docker paths
├── sharedserver/
│   └── conf/
│       └── sharedserver.conf   # Docker paths
└── gameserver/
    └── conf/
        └── gameserver.conf     # Docker paths
```

---

## 🚀 Next Steps

### 1. Install Build Dependencies (One-time)

```bash
sudo apt-get update
sudo apt-get install -y build-essential g++ make libmariadb-dev libmariadb-dev-compat \
    libxerces-c-dev lua5.1 liblua5.1-0-dev libicu-dev libcurl4-openssl-dev \
    zlib1g-dev libssl-dev pkg-config
```

### 2. Build the Servers

```bash
cd /mnt/c/games/DarkEdenv670/server/dev-workstation/src

# Build all servers
make all

# Or build individually
make allloginserver
make allsharedserver
make allgameserver
```

### 3. Start Servers (After Build)

```bash
cd /mnt/c/games/DarkEdenv670/server/dev-workstation

# Start in order:
./start_loginserver.sh
./start_sharedserver.sh
./start_gameserver.sh
```

---

## 📝 Notes

- **Source Code:** Cleaned of build artifacts, ready for compilation
- **Config Files:** Two sets maintained (local WSL and Docker)
- **Build Tools:** Must be installed on WSL system (not in dev-workstation)
- **Build Output:** Will go to `bin/` and `lib/` directories
- **No Build Executed:** Structure is ready, but servers have NOT been built yet

---

## ✅ Verification Checklist

Before building, verify:
- [ ] Build dependencies installed (`g++`, `make`, `libmariadb-dev`, etc.)
- [ ] MySQL/MariaDB running and accessible
- [ ] Database `DARKEDEN` exists
- [ ] Database user `elcastle` with password `elca005` exists
- [ ] Config files have correct paths (already done)
- [ ] Directory structure is correct (already done)

