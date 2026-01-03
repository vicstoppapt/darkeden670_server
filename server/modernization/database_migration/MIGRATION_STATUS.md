# Database Migration Status

## Current Status: Ready for WSL Import

### ✅ Completed Steps

1. **VMware Database Dumps** - ✅ COMPLETE
   - Table dumps created in `table_dumps/` directory
   - Full database dump(s) available in `database_migration/` directory
   - Table list files generated

### 📋 Next Steps (WSL Side)

Follow these steps in order:

#### Step 1: Backup Current WSL Configuration
```bash
cd /mnt/c/games/DarkEdenv670/server/modernization/database_migration
./02_backup_wsl_config.sh
```

This will backup:
- `WorldDBInfo` (database connection settings)
- `ServerInfo` (if exists)
- Create a restore script for later

#### Step 2: Recreate WSL Database
⚠️ **WARNING: This will DELETE the current database!**

```bash
./06_recreate_wsl_database.sh
```

This will:
- Drop the existing `DARKEDEN` database
- Create a fresh `DARKEDEN` database with utf8mb4 charset

#### Step 3: Import Tables

**Option A: Import Full Database Dump (Faster)**
```bash
# Find the full dump file
ls -lh darkeden_full_dump_*.sql

# Import it
mysql -u root -p'c547vk92b1ELV"' < darkeden_full_dump_YYYYMMDD_HHMMSS.sql
```

**Option B: Import Tables Individually (More Control)**
```bash
./07_import_tables.sh
```

This will:
- Import each table from `table_dumps/` directory
- Verify each import (row counts)
- Generate a status report
- Log any errors

#### Step 4: Restore WSL Configuration
```bash
./08_restore_wsl_config.sh
```

This will:
- Restore `WorldDBInfo` with WSL connection details
- Update database connection settings for WSL

#### Step 5: Verify Import
```bash
./09_verify_import.sh
./10_check_critical_tables.sh
```

This will:
- Compare table counts with old database
- Check critical InfoManager tables
- Generate verification report

---

## Files Available

### Table Dumps
- Location: `table_dumps/`
- Count: ~565 files
- Format: Data-only (INSERT statements)

### Full Database Dump
- Location: `database_migration/`
- Files: `darkeden_full_dump_*.sql`
- Format: Complete database with CREATE TABLE statements

### Table Lists
- `vmware_table_list.txt` - List of all tables
- `vmware_table_details.txt` - Table details with row counts

---

## Important Notes

1. **Table Dumps are Data-Only**: The individual table dumps in `table_dumps/` contain only INSERT statements. Tables must exist before importing.

2. **Full Dump Has Schema**: The full database dump includes CREATE TABLE statements, so it can create the database structure.

3. **Choose Your Method**:
   - **Full Dump**: Faster, but less control
   - **Table-by-Table**: More control, better error handling, can skip problematic tables

4. **Configuration**: After import, make sure to restore WSL configuration (Step 4) so the server knows how to connect to the database.

---

## Troubleshooting

### If tables don't exist:
- Use the full database dump first to create structure
- Or create tables from schema before importing data

### If import fails:
- Check `import_logs/` directory for error details
- Check `import_status.txt` for summary
- Some tables may need to be imported in dependency order

### If configuration is lost:
- Run `./08_restore_wsl_config.sh` again
- Or manually restore from `wsl_config_backup/`

---

## Ready to Start?

Run Step 1 now:
```bash
cd /mnt/c/games/DarkEdenv670/server/modernization/database_migration
./02_backup_wsl_config.sh
```

