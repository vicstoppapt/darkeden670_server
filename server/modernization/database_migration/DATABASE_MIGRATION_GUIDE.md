# Complete Database Migration Guide: VMware → WSL

## Overview
This guide provides step-by-step instructions and scripts to properly migrate the DarkEden database from the old VMware machine to the new WSL environment. This will recover all missing tables and data while preserving server configuration.

## Prerequisites
1. Access to the old VMware machine with the working database
2. Access to the WSL MySQL server
3. MySQL root password for both systems
4. Sufficient disk space (database is typically 100-500MB)

## Important Notes
- **Configuration tables** (like `WorldDBInfo`) will be preserved/updated separately
- All **game data tables** will be completely migrated from the old database
- The migration is done **table by table** for verification and troubleshooting
- A rollback plan is included in case of issues

---

## Step 1: Prepare Old Database (VMware)

### 1.1 Connect to VMware MySQL
```bash
# On VMware machine
mysql -u root -p
```

### 1.2 List All Tables
```sql
USE DARKEDEN;
SHOW TABLES;
```

Save this list to a file for reference.

### 1.3 Create Table List File
Run the script `01_list_all_tables.sh` on the VMware machine to generate a complete list.

---

## Step 2: Backup Configuration (WSL)

### 2.1 Backup Current WSL Configuration
On WSL, run:
```bash
./02_backup_wsl_config.sh
```

This will backup:
- `WorldDBInfo` (database connections)
- `ServerInfo` (server configuration)
- Any other configuration tables

---

## Step 3: Export Database from VMware

### 3.1 Full Database Dump
On VMware machine, run:
```bash
./03_dump_full_database.sh
```

This creates:
- `darkeden_full_dump.sql` - Complete database dump
- `darkeden_table_list.txt` - List of all tables

### 3.2 Table-by-Table Dumps (Recommended)
For better control and verification:
```bash
./04_dump_tables_individually.sh
```

This creates individual `.sql` files for each table in `table_dumps/` directory.

---

## Step 4: Transfer Files to WSL

### 4.1 Copy Dump Files
Use SCP, shared folder, or any transfer method:
```bash
# Example using SCP from WSL
scp user@vmware-ip:/path/to/dumps/*.sql /mnt/c/games/DarkEdenv670/server/modernization/database_migration/table_dumps/
```

Or use the provided script:
```bash
./05_transfer_dumps.sh
```

---

## Step 5: Recreate WSL Database

### 5.1 Delete and Recreate Database
On WSL, run:
```bash
./06_recreate_wsl_database.sh
```

⚠️ **WARNING**: This will DELETE the current WSL database. Make sure you have backups!

---

## Step 6: Import Tables One by One

### 6.1 Import with Verification
```bash
./07_import_tables.sh
```

This script:
- Imports each table individually
- Verifies import success (row counts)
- Logs any errors
- Creates a report

### 6.2 Manual Import (if needed)
```bash
mysql -u root -p DARKEDEN < table_dumps/TableName.sql
```

---

## Step 7: Restore Configuration

### 7.1 Restore WSL-Specific Configuration
```bash
./08_restore_wsl_config.sh
```

This updates:
- `WorldDBInfo` with WSL connection details
- `ServerInfo` if needed
- Any other WSL-specific settings

---

## Step 8: Verification

### 8.1 Verify All Tables
```bash
./09_verify_import.sh
```

This compares:
- Table count (should match old database)
- Row counts (should match or be close)
- Identifies any missing tables

### 8.2 Check Critical Tables
```bash
./10_check_critical_tables.sh
```

Verifies:
- All `*Info` tables exist
- Item tables have data
- Zone tables are complete
- Monster tables are loaded

---

## Step 9: Test Server

### 9.1 Start Gameserver
```bash
cd /mnt/c/games/DarkEdenv670/server/dev-workstation/bin
./gameserver -f ../conf/gameserver.conf -t ../conf/test_gameserver.conf
```

### 9.2 Monitor Logs
Watch for:
- Missing table errors (should be none)
- Missing data warnings (should be minimal)
- Successful initialization messages

---

## Troubleshooting

### Problem: Table import fails
**Solution**: Check the error log, manually import that table, update `import_status.txt`

### Problem: Configuration lost
**Solution**: Run `08_restore_wsl_config.sh` again

### Problem: Row count mismatch
**Solution**: Check for data type issues or character encoding problems

### Problem: Foreign key constraints fail
**Solution**: Import tables in dependency order (see `table_dependency_order.txt`)

---

## Rollback Plan

If migration fails:
```bash
./99_rollback_migration.sh
```

This will:
1. Restore the database from backup
2. Restore configuration
3. Reset to pre-migration state

---

## Script Files

All scripts are located in:
```
server/modernization/database_migration/
```

---

## Next Steps After Migration

1. **Test all game features** to ensure data integrity
2. **Compare item counts** between old and new database
3. **Verify zone data** is complete
4. **Check monster spawns** work correctly
5. **Update documentation** with any issues found

---

## Estimated Time

- Full migration: 30-60 minutes
- Table-by-table: 1-2 hours (more thorough)

---

## Support

If you encounter issues:
1. Check the error logs in `database_migration/logs/`
2. Review the verification reports
3. Consult the troubleshooting section
4. Check individual table dumps for corruption

