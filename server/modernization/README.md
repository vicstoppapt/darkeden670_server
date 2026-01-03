# Modernization Tools and Database

This directory contains all modernization tools, database management scripts, and related documentation.

---

## 📁 Directory Structure

```
modernization/
├── README.md                    # This file
├── scripts/
│   └── database/               # Database management scripts
│       ├── database_setup.sh
│       ├── export_database.sh
│       ├── import_database.sh
│       ├── verify_database.sh
│       ├── clean_and_recreate_modern.sh
│       ├── run_clean_recreate.sh
│       ├── install_mysql8_modern.sh
│       ├── fix_mysql4_to_mysql8.sh
│       └── fix_sql_dates.py
├── docs/
│   └── database/               # Database documentation
│       ├── README.md           # Database tools index
│       ├── DATABASE_SETUP.md
│       ├── DATABASE_MIGRATION.md
│       └── ... (9 total files)
├── initdb/                     # Initial database schema
│   ├── DARKEDEN_modern.sql     # Modern DarkEden schema (36MB)
│   └── USERINFO_modern.sql     # Modern UserInfo schema
├── database_backup/            # SQL dump files
│   ├── DARKEDEN.sql           # DarkEden database dump
│   └── USERINFO.sql           # UserInfo database dump
├── DATABASE_ORGANIZATION_COMPLETE.md  # Organization summary
└── PASSWORDS.txt               # Password reference (keep secure!)
```

---

## 🚀 Quick Start

### **Database Setup**
```bash
cd server/modernization
./scripts/database/database_setup.sh
```

### **Database Migration**
```bash
cd server/modernization

# Export
./scripts/database/export_database.sh --source-password=pass

# Import
./scripts/database/import_database.sh --target-password=pass

# Verify
./scripts/database/verify_database.sh
```

### **Deploy to Production**
```bash
cd server/modernization

# Deploy binaries
./scripts/deploy/deploy_to_production.sh

# Verify deployment
./scripts/deploy/verify_production.sh

# Review config differences
./scripts/deploy/update_production_configs.sh
```

### **Prepare for Local Testing**
```bash
cd server/modernization

# Update configs for local testing (changes IPs to 127.0.0.1)
./scripts/deploy/prepare_local_testing.sh
```

See `docs/TESTING_GUIDE.md` and `docs/CLIENT_CONFIGURATION.md` for complete testing instructions.

---

## 📚 Documentation

### **Modernization Roadmap**
- **[Modernization Roadmap](docs/MODERNIZATION_ROADMAP.md)** - Comprehensive roadmap for modernizing core dependencies (Xerces, C++, Lua, XML→JSON)

### **Database**
- **[Database README](docs/database/README.md)** - Complete database tools index
- **[Database Quick Start](docs/database/DATABASE_QUICK_START.md)** - Fast database setup
- **[Database Setup](docs/database/DATABASE_SETUP.md)** - Complete setup guide
- **[Database Migration](docs/database/DATABASE_MIGRATION.md)** - Migration guide
- **[Organization Summary](DATABASE_ORGANIZATION_COMPLETE.md)** - Organization details

---

## 🔧 Scripts

### **Database Scripts** (`scripts/database/`)
- **`database_setup.sh`** - Automated database setup
- **`export_database.sh`** - Export database from MySQL
- **`import_database.sh`** - Import database into MySQL
- **`verify_database.sh`** - Verify database configuration
- **`clean_and_recreate_modern.sh`** - Clean and recreate database
- **`run_clean_recreate.sh`** - Wrapper script
- **`install_mysql8_modern.sh`** - Install MySQL 8
- **`fix_mysql4_to_mysql8.sh`** - Fix MySQL 4 compatibility
- **`fix_sql_dates.py`** - Fix SQL date defaults

### **Deployment Scripts** (`scripts/deploy/`)
- **`deploy_to_production.sh`** - Deploy binaries to production
- **`verify_production.sh`** - Verify production deployment
- **`update_production_configs.sh`** - Show config differences
- **`README.md`** - Deployment documentation

---

## 🔐 Security

**Important:** 
- Keep `PASSWORDS.txt` secure and do NOT commit to version control
- Change default passwords in production
- Use strong passwords for database users

---

**Last Updated:** December 2024
