# Directory Structure Guide

This document explains the organized directory structure and where to find things.

## 📁 Directory Organization

All files have been organized into logical categories for easier navigation.

```
dev-workstation/
├── README.md                    # Main navigation (START HERE)
├── DIRECTORY_STRUCTURE.md       # This file
│
├── docs/                        # 📚 All Documentation
│   ├── FILE_TYPES.md           # ⭐ File types explained (.cpp, .h, .o, .smp, .ssi)
│   ├── INDEX.md                # Complete documentation index
│   ├── guides/                 # How-to guides
│   │   ├── BUILD.md            # Build instructions
│   │   ├── SERVER_STARTUP_ORDER.md
│   │   ├── SERVICE_MANAGEMENT.md
│   │   └── ...
│   ├── reference/              # Reference materials
│   │   ├── DATABASE_ANALYSIS.md
│   │   ├── ITEM_DATABASE_STRUCTURE.md
│   │   └── ...
│   └── history/                # Archive (old status reports)
│       ├── TEST_RESULTS.md
│       ├── FIXES_SUMMARY.md
│       └── ...
│
├── scripts/                     # 🔧 All Scripts
│   ├── build/                  # Build/compilation scripts
│   │   ├── build.sh
│   │   ├── build_loginserver.sh
│   │   ├── build_gameserver.sh
│   │   └── build_sharedserver.sh
│   ├── start/                  # Server startup scripts
│   │   ├── start_loginserver.sh
│   │   ├── start_sharedserver.sh
│   │   ├── start_gameserver.sh
│   │   └── start_all_servers.sh
│   ├── diagnose/               # Status checking scripts
│   │   ├── check_server_status.sh
│   │   ├── check_mysql_connection.sh
│   │   ├── diagnose_servers.sh
│   │   └── diagnose_db.sh
│   ├── fix/                    # Maintenance/fix scripts
│   │   ├── fix_*.py            # Python fix scripts
│   │   ├── fix_*.sh            # Shell fix scripts
│   │   └── apply_fixes.sh
│   ├── services/               # Systemd service files
│   │   ├── darked-loginserver.service
│   │   └── darked-sharedserver.service
│   └── copy_all_zone_files.sh
│
├── sql/                        # 💾 SQL Scripts
│   ├── maintenance/            # Maintenance SQL
│   │   ├── check_*.sql
│   │   ├── verify_*.sql
│   │   ├── create_*.sql
│   │   └── update_*.sql
│   ├── queries/                # Query scripts
│   └── table_creation/         # Table creation scripts
│
├── database_migration/         # 🗄️ Database Migration
│   ├── README.md               # Migration guide
│   ├── START_MIGRATION.sh      # Main migration script
│   ├── 00_QUICK_START.md
│   ├── 01_list_all_tables.sh
│   ├── ... (all migration scripts)
│   └── table_dumps/            # Table dump files
│
├── conf/                       # ⚙️ Configuration
│   ├── gameserver.conf
│   ├── loginserver.conf
│   └── sharedserver.conf
│
├── bin/                        # 📦 Compiled Executables
│   ├── gameserver
│   ├── loginserver
│   └── sharedserver
│
├── data/                       # 🎮 Game Assets (NOT created by build)
│   ├── *.smp                   # Zone map files
│   ├── *.ssi                   # Zone static object files
│   ├── *.bin                   # Game data files
│   └── 20060822MapBackup/      # Backup maps
│
├── script/                     # 📜 Lua Scripts
│   ├── zone/                   # Zone scripts
│   ├── skill/                  # Skill scripts
│   └── effect/                 # Effect scripts
│
├── log/                        # 📝 Log Files
│   ├── gameserver.log
│   ├── loginserver.log
│   └── sharedserver.log
│
└── src/                        # 💻 Source Code
    └── server/
        ├── gameserver/         # Game server source
        ├── loginserver/        # Login server source
        └── sharedserver/       # Shared server source
```

---

## 🎯 Quick Navigation

### **Need to...**

| Task | Location |
|------|----------|
| **Build server** | `scripts/build/build.sh` |
| **Start servers** | `scripts/start/start_*.sh` |
| **Check status** | `scripts/diagnose/check_server_status.sh` |
| **View logs** | `log/*.log` |
| **Edit config** | `conf/*.conf` |
| **Run SQL** | `sql/maintenance/*.sql` |
| **Read docs** | `docs/FILE_TYPES.md` (start here!) |
| **Migrate database** | `database_migration/START_MIGRATION.sh` |

---

## 📚 Documentation Locations

- **Main Index:** `README.md` (root)
- **File Types Guide:** `docs/FILE_TYPES.md` ⭐
- **All Documentation:** `docs/INDEX.md`
- **Guides:** `docs/guides/`
- **Reference:** `docs/reference/`
- **History/Archive:** `docs/history/`

---

## ⚠️ Important Notes

### **What Changed:**
- ✅ Scripts moved from root → `scripts/` (organized by category)
- ✅ Documentation moved → `docs/` (organized by type)
- ✅ SQL files moved → `sql/` (organized by purpose)
- ✅ All functionality preserved, just better organized

### **Path Updates:**
Scripts now use relative paths from their new locations. If you reference scripts from other scripts, update paths:
- Old: `./build.sh` → New: `scripts/build/build.sh`
- Old: `./start_loginserver.sh` → New: `scripts/start/start_loginserver.sh`

### **What Stayed:**
- `conf/` - Configuration files (unchanged)
- `bin/` - Executables (unchanged)
- `data/` - Game assets (unchanged)
- `src/` - Source code (unchanged)
- `database_migration/` - Migration tools (unchanged)

---

## 🔍 Finding Files

### **Lost a file?** Check these locations:

1. **Scripts** → `scripts/` (build, start, diagnose, fix, services)
2. **Documentation** → `docs/` (guides, reference, history)
3. **SQL** → `sql/` (maintenance, queries)
4. **Old status reports** → `docs/history/`
5. **How-to guides** → `docs/guides/`

---

**Last Updated:** 2025-12-28

