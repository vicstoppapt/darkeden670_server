# Production Deployment Scripts

Scripts for deploying the modernized server to the production environment.

---

## 📋 Scripts

### **deploy_to_production.sh**
Deploys binaries from development to production environment.

**Features:**
- ✅ Creates automatic backup of existing production binaries
- ✅ Copies gameserver, loginserver, sharedserver from dev to prod
- ✅ Makes binaries executable
- ✅ Verifies deployment
- ✅ Preserves production structure

**Usage:**
```bash
cd DK670_Source/server/modernization
./scripts/deploy/deploy_to_production.sh
```

**What it does:**
1. Checks that dev binaries exist
2. Creates backup in `prod-environment/darkeden/vs/bin/backup_YYYYMMDD_HHMMSS/`
3. Copies binaries to production
4. Makes binaries executable
5. Verifies deployment

**Note:** Configuration files are NOT updated automatically. Review them manually.

---

### **update_production_configs.sh**
Shows differences between development and production configuration files.

**Features:**
- ✅ Shows diff between dev and prod configs
- ✅ Creates backup of production configs
- ✅ Does NOT automatically update (manual review required)

**Usage:**
```bash
cd DK670_Source/server/modernization
./scripts/deploy/update_production_configs.sh
```

**What it does:**
1. Shows differences in config files
2. Creates backup of production configs
3. Provides guidance for manual updates

---

### **verify_production.sh**
Verifies that production deployment is correct.

---

### **prepare_local_testing.sh**
Prepares production environment for local testing by updating IP addresses.

**Features:**
- ✅ Creates backup of configuration files
- ✅ Updates all IP addresses from production IPs to `127.0.0.1`
- ✅ Preserves `HomePath` (stays as `/home/darkeden/vs`)
- ✅ Safe for testing (backup created first)

**Usage:**
```bash
cd DK670_Source/server/modernization
./scripts/deploy/prepare_local_testing.sh
```

**What it does:**
1. Creates backup in `prod-environment/darkeden/vs/conf/backup_local_test_YYYYMMDD_HHMMSS/`
2. Updates `gameserver.conf` - changes all `192.168.0.19` to `127.0.0.1`
3. Updates `loginserver.conf` - changes all `192.168.0.19` to `127.0.0.1`
4. Updates `sharedserver.conf` - changes all `192.168.0.19` to `127.0.0.1`

**Note:** After testing, restore production configs from backup or manually update IPs back.

**Features:**
- ✅ Checks all binaries are present and executable
- ✅ Checks configuration files exist
- ✅ Checks wrapper scripts exist
- ✅ Checks directory structure

**Usage:**
```bash
cd DK670_Source/server/modernization
./scripts/deploy/verify_production.sh
```

---

## 🚀 Deployment Workflow

### **1. Build Development Server**
```bash
cd DK670_Source/server/dev-workstation
./scripts/build/build.sh all
```

### **2. Deploy to Production**
```bash
cd DK670_Source/server/modernization
./scripts/deploy/deploy_to_production.sh
```

### **3. Verify Deployment**
```bash
./scripts/deploy/verify_production.sh
```

### **4. Review Configuration**
```bash
./scripts/deploy/update_production_configs.sh
# Manually review and update configs if needed
```

### **5. Start Production Servers**
```bash
cd ../../prod-environment
./stop  # Stop existing servers
./start # Start with new binaries (all servers in one terminal)
```

**Note:** The `start` script runs all three servers (shared, login, game) together in one terminal session. They start in sequence with delays between each.

---

## 📁 Production Structure

The production environment follows this structure:
```
prod-environment/
├── start                    # Start script
├── stop                     # Stop script
└── darkeden/
    └── vs/
        ├── bin/             # Executables and wrapper scripts
        │   ├── gameserver
        │   ├── loginserver
        │   ├── sharedserver
        │   ├── 1            # Wrapper: starts loginserver
        │   ├── 2            # Wrapper: starts sharedserver
        │   ├── 3            # Wrapper: starts gameserver
        │   ├── 4            # Wrapper: stop script
        │   └── 5            # Wrapper: strip binaries
        ├── conf/            # Configuration files
        │   ├── gameserver.conf
        │   ├── loginserver.conf
        │   └── sharedserver.conf
        ├── data/            # Game data files
        ├── lib/             # Library files
        └── script/          # Lua scripts
```

---

## ⚠️ Important Notes

1. **Backups:** Automatic backups are created before deployment
2. **Configs:** Configuration files are NOT automatically updated
3. **Structure:** Production structure is preserved
4. **Testing:** Always verify deployment before starting servers
5. **Rollback:** Use backups in `bin/backup_*/` to rollback if needed

---

## 🔄 Rollback

If you need to rollback to previous binaries:

```bash
cd DK670_Source/server/prod-environment/darkeden/vs/bin
# Find the backup directory
ls -la backup_*
# Copy binaries from backup
cp backup_YYYYMMDD_HHMMSS/gameserver ./gameserver
cp backup_YYYYMMDD_HHMMSS/loginserver ./loginserver
cp backup_YYYYMMDD_HHMMSS/sharedserver ./sharedserver
chmod +x gameserver loginserver sharedserver
```

---

**Last Updated:** December 2024

