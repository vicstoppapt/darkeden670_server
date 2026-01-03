# DarkEden v670 Server

Complete server setup and management for DarkEden v670.

---

## 📚 Quick Navigation

### **Getting Started**
- **[Server Setup](dev-workstation/README.md)** - Set up game server
- **[Server Modernization](modernization/dev-workstation-docs/MODERNIZATION_COMPLETE.md)** - Complete modernization documentation
- **[Database Setup](modernization/docs/database/DATABASE_QUICK_START.md)** - Set up database quickly

### **Architecture**
- **[Project Architecture](../README.md)** - Complete system architecture documentation

### **Development**
- **[Development Environment](dev-workstation/)** - Game server source and binaries
- **[Modernization Tools](modernization/)** - Database tools and modernization scripts

---

## 🗂️ Directory Structure

```
server/
├── README.md                    # This file
├── dev-workstation/            # Development environment
│   ├── bin/                    # Compiled executables
│   ├── conf/                   # Configuration files
│   ├── data/                   # Game data files
│   └── src/                    # Source code
├── docker/                     # Docker deployment
│   ├── gameserver/             # Game server container
│   ├── loginserver/            # Login server container
│   ├── sharedserver/           # Shared server container
│   └── shared/                 # Shared data/libs/scripts
├── modernization/              # Modernization tools and database
├── modernization/               # Modernization tools and database
│   ├── scripts/
│   │   └── database/          # Database management scripts
│   ├── docs/
│   │   └── database/           # Database documentation
│   ├── initdb/                 # Initial database schema
│   ├── database_backup/        # SQL dump files
│   ├── DATABASE_ORGANIZATION_COMPLETE.md
│   └── PASSWORDS.txt           # Password reference (keep secure!)
```

---

## 🚀 Quick Start

### **1. Set Up Database**
```bash
cd modernization
./scripts/database/database_setup.sh
```

### **2. Build Server**
```bash
cd docker
./build-gameserver.sh
```

### **3. Start Servers**
```bash
cd dev-workstation
./start
```

---

## 📖 Documentation

### **Server**
- **[Server README](dev-workstation/README.md)** - Server overview
- **[Modernization Complete](modernization/dev-workstation-docs/MODERNIZATION_COMPLETE.md)** - Complete modernization details
- **[Build Guide](modernization/dev-workstation-docs/guides/BUILD.md)** - Build instructions
- **[Server Startup](modernization/dev-workstation-docs/guides/SERVER_STARTUP_ORDER.md)** - Startup sequence

### **Database**
- **[Database README](modernization/docs/database/README.md)** - Database tools overview
- **[Quick Start](modernization/docs/database/DATABASE_QUICK_START.md)** - Fast database setup
- **[Migration Guide](modernization/docs/database/DATABASE_MIGRATION.md)** - Database migration

### **Architecture**
- **[Project Architecture](../README.md)** - Complete system architecture

---

## 🔧 Common Tasks

### **Database Management**
```bash
cd modernization

# Setup new database
./scripts/database/database_setup.sh

# Export existing database
./scripts/database/export_database.sh --source-password=pass

# Import database
./scripts/database/import_database.sh --target-password=pass

# Verify database
./scripts/database/verify_database.sh
```

### **Production Deployment**
```bash
cd modernization

# Deploy to production
./scripts/deploy/deploy_to_production.sh

# Verify deployment
./scripts/deploy/verify_production.sh

# Review config differences
./scripts/deploy/update_production_configs.sh
```

### **Server Management**
```bash
cd dev-workstation

# Start servers
./start

# Stop servers
./stop

# Check status (see modernization/dev-workstation-scripts/)
```

---

## 🔐 Security

**Important:** 
- Keep `modernization/PASSWORDS.txt` secure and do NOT commit to version control
- Change default passwords in production
- Use strong passwords for database users

---

## 📝 Notes

- **Development Environment** (`dev-workstation/`) - Game server code, builds, and runtime
- **Modernization Tools** (`modernization/`) - Database tools and modernization scripts
- **Docker** (`docker/`) - Docker containerization and deployment
- All scripts are executable and ready to use

---

**Last Updated:** December 2024  
**Version:** DarkEden v670
