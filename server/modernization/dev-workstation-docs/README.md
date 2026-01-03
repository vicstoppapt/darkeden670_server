# DarkEden v670 Server - Development Environment

Welcome to the DarkEden v670 server development environment. This README provides navigation to all documentation and resources.

## 📚 Quick Navigation

### **Getting Started**
- **[File Types Guide](docs/FILE_TYPES.md)** ⭐ - Understanding .cpp, .h, .o, .smp, .ssi files and build process
- **[Modernization Complete](docs/MODERNIZATION_COMPLETE.md)** ⭐ - Complete documentation of server stability improvements
- **[Build Guide](docs/guides/BUILD.md)** - How to compile the server
- **[Server Startup Guide](docs/guides/SERVER_STARTUP_ORDER.md)** - How to start all servers
- **[Service Management](docs/guides/SERVICE_MANAGEMENT.md)** - Running servers as systemd services

### **Scripts**
- **[Build Scripts](scripts/build/)** - Compilation scripts (`build.sh`, `build_*.sh`)
- **[Start Scripts](scripts/start/)** - Server startup scripts (`start_*.sh`)
- **[Diagnostic Scripts](scripts/diagnose/)** - Status checking scripts (`check_*.sh`, `diagnose_*.sh`)
- **[Fix Scripts](scripts/fix/)** - Maintenance and fix scripts (`fix_*.py`, `fix_*.sh`)
- **[Maintenance Scripts](scripts/maintenance/)** - Cleanup and maintenance scripts (`cleanup_logs.sh`)
- **[Debug Scripts](scripts/debug/)** - Debugging tools (`gdb_gameserver.sh`)

### **Database**
- **[Database Migration](database_migration/README.md)** - Complete database migration guide
- **[SQL Scripts](sql/)** - SQL maintenance and query scripts
- **[Database Reference](docs/reference/)** - Database structure documentation

### **Configuration**
- **[Configuration Files](conf/)** - Server configuration (`.conf` files)
- **[Config Guide](docs/guides/)** - Configuration documentation

---

## 🗂️ Directory Structure

```
dev-workstation/
├── README.md              # This file - main navigation
├── docs/                  # Documentation
│   ├── FILE_TYPES.md      # File types explained (⭐ READ THIS FIRST)
│   ├── guides/            # How-to guides
│   ├── reference/         # Reference materials
│   └── history/           # Old status reports (archive)
├── scripts/               # All executable scripts
│   ├── build/             # Build/compilation scripts
│   ├── start/             # Server startup scripts
│   ├── diagnose/          # Status checking scripts
│   ├── fix/               # Maintenance/fix scripts
│   └── services/          # Systemd service files
├── sql/                   # SQL scripts
│   ├── maintenance/       # Maintenance SQL
│   ├── queries/           # Query scripts
│   └── table_creation/    # Table creation scripts
├── database_migration/    # Database migration tools
│   ├── README.md          # Migration guide
│   ├── START_MIGRATION.sh # Main migration script
│   └── table_dumps/       # Table dump files
├── conf/                  # Configuration files
├── bin/                   # Compiled executables
├── data/                  # Game data files (.smp, .ssi, .bin)
├── script/                # Lua scripts
├── log/                   # Log files
└── src/                   # Source code
```

---

## 🚀 Quick Start

### **1. Build the Server**
```bash
cd server/dev-workstation
./scripts/build/build.sh all
```

### **2. Start Servers (in order)**
```bash
# Terminal 1
./scripts/start/start_loginserver.sh

# Terminal 2 (wait 5 seconds)
./scripts/start/start_sharedserver.sh

# Terminal 3 (wait 5 seconds)
./scripts/start/start_gameserver.sh
```

### **3. Check Server Status**
```bash
./scripts/diagnose/check_server_status.sh
```

---

## 📖 Important Documentation

### **Must Read**
1. **[FILE_TYPES.md](docs/FILE_TYPES.md)** - Understanding file types and build process
2. **[BUILD.md](docs/guides/BUILD.md)** - How to compile
3. **[SERVER_STARTUP_ORDER.md](docs/guides/SERVER_STARTUP_ORDER.md)** - Server startup sequence

### **Configuration**
- **[Configuration Guide](docs/guides/)** - Server configuration
- **[WorldDBInfo Setup](docs/reference/UPDATE_WORLDDBINFO.md)** - Database connection config

### **Database**
- **[Database Migration](database_migration/README.md)** - Complete migration guide
- **[Item Database Structure](docs/reference/ITEM_DATABASE_STRUCTURE.md)** - Item tables reference
- **[Database Analysis](docs/reference/DATABASE_ANALYSIS.md)** - Database status

### **Troubleshooting**
- **[How to Check Servers](docs/guides/HOW_TO_CHECK_SERVERS.md)** - Status checking
- **[Service Management](docs/guides/SERVICE_MANAGEMENT.md)** - Service troubleshooting

---

## 🔧 Common Tasks

### **Build Server**
```bash
./scripts/build/build.sh all
# Or individually:
./scripts/build/build_loginserver.sh
./scripts/build/build_sharedserver.sh
./scripts/build/build_gameserver.sh
```

### **Start Servers as Services**
```bash
sudo systemctl start darked-loginserver.service
sudo systemctl start darked-sharedserver.service
./scripts/start/start_gameserver.sh
```

### **Check Status**
```bash
./scripts/diagnose/check_server_status.sh
```

### **View Logs**
```bash
tail -f log/loginserver.log
tail -f log/sharedserver.log
tail -f log/gameserver.log
```

### **Database Maintenance**
```bash
# Check database connection
./scripts/diagnose/check_mysql_connection.sh

# Run SQL query
mysql -u root -p'c547vk92b1ELV"' DARKEDEN < sql/queries/check_option58.sql
```

---

## 📁 Key Files Explained

### **Source Code**
- `src/server/gameserver/` - Game server source code (`.cpp`, `.h` files)
- `src/server/loginserver/` - Login server source code
- `src/server/sharedserver/` - Shared server source code

### **Game Assets** (NOT created by build)
- `data/*.smp` - Zone map files (must copy from old server)
- `data/*.ssi` - Zone static object files (must copy from old server)
- `data/*.bin` - Game data files (treasure lists, etc.)
- `script/` - Lua scripts

### **Configuration**
- `conf/gameserver.conf` - Game server configuration
- `conf/loginserver.conf` - Login server configuration
- `conf/sharedserver.conf` - Shared server configuration

### **Build Output**
- `bin/gameserver` - Compiled game server (created by `make`)
- `bin/loginserver` - Compiled login server
- `bin/sharedserver` - Compiled shared server

---

## ⚠️ Important Notes

### **What `make` Creates:**
- ✅ `.o` files (object files - temporary)
- ✅ `gameserver`, `loginserver`, `sharedserver` (executables)
- ✅ `.a` files (static libraries)

### **What `make` Does NOT Create:**
- ❌ `.smp` files - Must copy from old server
- ❌ `.ssi` files - Must copy from old server
- ❌ `.bin` files - Must copy from old server
- ❌ `.lua` files - Written manually or copied
- ❌ `.sql` files - Database schemas/data
- ❌ `.conf` files - Configuration files

**See [FILE_TYPES.md](docs/FILE_TYPES.md) for complete explanation.**

---

## 🔗 Related Resources

- [Database Migration Guide](database_migration/README.md)
- [File Types Reference](docs/FILE_TYPES.md)
- [Build Documentation](docs/guides/BUILD.md)
- [Server Startup Guide](docs/guides/SERVER_STARTUP_ORDER.md)

---

## 📝 File Organization

Files have been organized into logical directories for easier navigation:
- **Scripts** → `scripts/` (build, start, diagnose, fix, services)
- **SQL Files** → `sql/` (maintenance, queries, table creation)
- **Documentation** → `docs/` (guides, reference, history)

All scripts maintain their original functionality, just organized better. See [DIRECTORY_STRUCTURE.md](DIRECTORY_STRUCTURE.md) for complete details.

---

**Last Updated:** 2025-12-28  
**Project:** DarkEden v670 Server Development Environment

