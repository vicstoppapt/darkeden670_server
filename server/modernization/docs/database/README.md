# Database Tools and Documentation

Complete database setup, migration, and management tools for DarkEden v670.

---

## 📚 Documentation

### **Getting Started**
- **[Quick Start Guide](DATABASE_QUICK_START.md)** ⭐ - Fastest way to set up database
- **[Migration Quick Start](MIGRATION_QUICK_START.md)** ⭐ - Fastest way to migrate database

### **Complete Guides**
- **[Database Setup Guide](DATABASE_SETUP.md)** - Complete setup instructions
- **[Database Migration Guide](DATABASE_MIGRATION.md)** - Complete migration instructions

### **Status & Reference**
- **[Configuration Summary](DATABASE_CONFIGURATION_SUMMARY.md)** - Tools overview
- **[Status Update](DATABASE_STATUS_UPDATE.md)** - Current database status
- **[Modern Setup Complete](MODERN_DATABASE_SETUP_COMPLETE.md)** - MySQL 8 setup completion
- **[MySQL 8 Setup](MYSQL8_SETUP_COMPLETE.md)** - MySQL 8 installation guide

---

## 🔧 Scripts

All database scripts are located in `../../scripts/database/`:

### **Setup Scripts**
- **`database_setup.sh`** - Automated database setup
- **`install_mysql8_modern.sh`** - Install MySQL 8 with DarkEden configuration
- **`clean_and_recreate_modern.sh`** - Clean and recreate database with modern schema
- **`run_clean_recreate.sh`** - Wrapper for clean and recreate

### **Migration Scripts**
- **`export_database.sh`** - Export database from existing MySQL server
- **`import_database.sh`** - Import database into MySQL server

### **Utility Scripts**
- **`verify_database.sh`** - Verify database setup and configuration
- **`fix_mysql4_to_mysql8.sh`** - Fix MySQL 4 SQL dumps for MySQL 8 compatibility
- **`fix_sql_dates.py`** - Fix date defaults in SQL files

---

## 🚀 Quick Start

### **New Database Setup**
```bash
cd server/modernization
./scripts/database/database_setup.sh
```

### **Migrate Existing Database**
```bash
cd server/modernization

# Step 1: Export
./scripts/database/export_database.sh --source-password=password

# Step 2: Import
./scripts/database/import_database.sh --target-password=password

# Step 3: Verify
./scripts/database/verify_database.sh
```

### **Clean and Recreate**
```bash
cd server/modernization
./scripts/database/run_clean_recreate.sh
```

---

## 📋 Script Usage

### **database_setup.sh**
Automated database setup with modern MySQL 8 schema.

```bash
cd modernization
./scripts/database/database_setup.sh [options]

Options:
  --root-password=PASSWORD    MySQL root password
  --db-password=PASSWORD       Password for elcastle user (default: elca005)
  --skip-import                Skip importing SQL schema files
```

### **export_database.sh**
Export database from existing MySQL server.

```bash
cd modernization
./scripts/database/export_database.sh [options]

Options:
  --source-host=HOST          Source MySQL host (default: 127.0.0.1)
  --source-port=PORT          Source MySQL port (default: 3306)
  --source-user=USER          Source MySQL user (default: root)
  --source-password=PASS      Source MySQL password
  --output-dir=DIR            Output directory (default: ./database_backup)
  --structure-only            Export only structure (no data)
  --data-only                 Export only data (no structure)
```

### **import_database.sh**
Import SQL dump files into MySQL.

```bash
cd modernization
./scripts/database/import_database.sh [options]

Options:
  --target-host=HOST          Target MySQL host (default: 127.0.0.1)
  --target-user=USER          Target MySQL user (default: root)
  --target-password=PASS      Target MySQL password
  --input-dir=DIR             Input directory (default: ./database_backup)
  --drop-existing             Drop existing databases before import
```

### **verify_database.sh**
Verify database setup and configuration.

```bash
cd modernization
./scripts/database/verify_database.sh [options]

Options:
  --db-password=PASSWORD      Password for elcastle user (default: elca005)
```

---

## 🔐 Database Credentials

**Default Configuration:**
- **User:** `elcastle`
- **Password:** `elca005`
- **Host:** `127.0.0.1`
- **Port:** `3306`
- **Databases:** `DARKEDEN`, `USERINFO`

**⚠️ Security Note:** Change default passwords in production!

See `../PASSWORDS.txt` for password reference (keep secure, do not commit to version control).

---

## 📁 Directory Structure

```
server/
└── modernization/
    ├── scripts/
    │   └── database/          # All database scripts
    │       ├── database_setup.sh
    │       ├── export_database.sh
    │       ├── import_database.sh
    │       ├── verify_database.sh
    │       └── ...
    ├── docs/
    │   └── database/          # All database documentation
    │       ├── README.md       # This file
    │       ├── DATABASE_SETUP.md
    │       ├── DATABASE_MIGRATION.md
    │       └── ...
    ├── database_backup/       # SQL dump files (created by export)
    ├── initdb/                # Initial database schema files
    └── PASSWORDS.txt          # Password reference (keep secure!)
```

---

## ✅ Features

### **Automated Setup**
- ✅ Creates databases with modern MySQL 8 schema
- ✅ Configures SQL mode for DarkEden compatibility
- ✅ Sets up database user with proper permissions
- ✅ Imports schema files automatically

### **Migration Tools**
- ✅ Export from local or remote MySQL servers
- ✅ Import with automatic database creation
- ✅ Structure-only or data-only exports
- ✅ Progress tracking and verification

### **Modern MySQL 8 Support**
- ✅ MySQL 8 compatible schema
- ✅ `mysql_native_password` authentication (C++ compatible)
- ✅ UTF-8 support (utf8mb4)
- ✅ Optimized for game server performance

---

## 🔗 Related Documentation

- **[Server README](../../README.md)** - Main server documentation
- **[Server Modernization](../../dev-workstation-docs/MODERNIZATION_COMPLETE.md)** - Server modernization details

---

**Last Updated:** December 2024  
**Version:** DarkEden v670

