# Quick Start Guide - Database Migration

## Fast Track (If you know what you're doing)

### On VMware Machine:
```bash
# 1. List all tables
./01_list_all_tables.sh

# 2. Dump tables individually (recommended)
./04_dump_tables_individually.sh

# Or dump full database (faster, less control)
./03_dump_full_database.sh
```

### Transfer Files:
```bash
# Copy table_dumps/ directory to WSL
# Use shared folder, USB, or network share
```

### On WSL Machine:
```bash
# 1. Backup current config
./02_backup_wsl_config.sh

# 2. Recreate database
./06_recreate_wsl_database.sh

# 3. Import tables
./07_import_tables.sh

# 4. Restore config
./08_restore_wsl_config.sh

# 5. Verify
./09_verify_import.sh
./10_check_critical_tables.sh
```

---

## Step-by-Step for First Time

See `DATABASE_MIGRATION_GUIDE.md` for detailed instructions.

---

## Common Issues

### MySQL Password Prompts
Edit scripts and add your password:
```bash
MYSQL_PASS="your_password"
mysql -u root -p$MYSQL_PASS ...
```

### Permission Denied
```bash
chmod +x *.sh
```

### Database Connection Failed
Check MySQL is running:
```bash
sudo service mysql status
# or
sudo systemctl status mysql
```

---

## Estimated Time
- Full database dump: 5-10 minutes
- Table-by-table dump: 15-30 minutes  
- Transfer: 5-15 minutes (depends on method)
- Import: 10-20 minutes
- Verification: 2-5 minutes

**Total: 30-80 minutes**

