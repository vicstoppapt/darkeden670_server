# Quick Start - Import Database Now

## ✅ Files Ready
- **565 table dump files** in `table_dumps/`
- **1 full database dump** (26MB): `darkeden_full_dump_20251228_231231.sql`
- **Table lists** generated

## 🚀 Start Migration (Choose One Method)

### Method 1: Full Database Dump (Recommended - Fastest)

This imports everything at once, including table structure:

```bash
cd /mnt/c/games/DarkEdenv670/server/modernization/database_migration

# Step 1: Backup config
./02_backup_wsl_config.sh

# Step 2: Recreate database
./06_recreate_wsl_database.sh

# Step 3: Import full dump
mysql -u root -p'c547vk92b1ELV"' < darkeden_full_dump_20251228_231231.sql

# Step 4: Restore config
./08_restore_wsl_config.sh

# Step 5: Verify
./09_verify_import.sh
./10_check_critical_tables.sh
```

### Method 2: Automated Script (Easiest)

Run the automated script that guides you through everything:

```bash
cd /mnt/c/games/DarkEdenv670/server/modernization/database_migration
./START_MIGRATION.sh
```

### Method 3: Table-by-Table (More Control)

If you want to import tables individually with verification:

```bash
cd /mnt/c/games/DarkEdenv670/server/modernization/database_migration

# Step 1: Backup config
./02_backup_wsl_config.sh

# Step 2: Recreate database
./06_recreate_wsl_database.sh

# Step 3: Create tables first (from full dump)
mysql -u root -p'c547vk92b1ELV"' < darkeden_full_dump_20251228_231231.sql

# Step 4: Import tables individually
./07_import_tables.sh

# Step 5: Restore config
./08_restore_wsl_config.sh

# Step 6: Verify
./09_verify_import.sh
./10_check_critical_tables.sh
```

---

## ⚠️ Important Notes

1. **Backup First**: Always run `02_backup_wsl_config.sh` first to save your current configuration
2. **Database Will Be Deleted**: `06_recreate_wsl_database.sh` will DELETE the current database
3. **Full Dump is Complete**: The full dump includes CREATE TABLE statements, so it can create everything
4. **Table Dumps are Data-Only**: Individual table dumps need tables to exist first

---

## 📊 Expected Results

After successful migration:
- All 565+ tables imported
- All game data restored
- Configuration updated for WSL
- Server should start without missing table errors

---

## 🎯 Recommended: Use Method 1 (Full Dump)

It's the fastest and most reliable method. Just run:

```bash
./02_backup_wsl_config.sh
./06_recreate_wsl_database.sh
mysql -u root -p'c547vk92b1ELV"' < darkeden_full_dump_20251228_231231.sql
./08_restore_wsl_config.sh
./09_verify_import.sh
```

Then start your gameserver and it should work! 🎉

