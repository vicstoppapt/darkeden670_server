# Database Migration Scripts

Complete scripts for migrating DarkEden database from VMware to WSL.

## Scripts Overview

| Script | Purpose | Run Where |
|--------|---------|-----------|
| `01_list_all_tables.sh` | List all tables in old database | VMware |
| `02_backup_wsl_config.sh` | Backup WSL configuration | WSL |
| `03_dump_full_database.sh` | Dump entire database | VMware |
| `04_dump_tables_individually.sh` | Dump each table separately | VMware |
| `05_transfer_dumps.sh` | Transfer files (template) | WSL |
| `06_recreate_wsl_database.sh` | Delete & recreate database | WSL |
| `07_import_tables.sh` | Import tables with verification | WSL |
| `08_restore_wsl_config.sh` | Restore WSL configuration | WSL |
| `09_verify_import.sh` | Verify import success | WSL |
| `10_check_critical_tables.sh` | Check critical tables | WSL |

## Documentation

- **`00_QUICK_START.md`** - Quick reference guide
- **`DATABASE_MIGRATION_GUIDE.md`** - Complete detailed guide

## Prerequisites

1. MySQL access on both machines
2. MySQL root password
3. Sufficient disk space
4. Scripts must be executable: `chmod +x *.sh`

## Usage

1. Read `DATABASE_MIGRATION_GUIDE.md` for full instructions
2. Or follow `00_QUICK_START.md` for quick reference
3. Run scripts in numerical order

## Configuration

Edit scripts to set:
- `MYSQL_USER` - MySQL username (default: root)
- `MYSQL_PASS` - MySQL password (or use `-p` prompts)
- `DB_NAME` - Database name (default: DARKEDEN)

## Important Notes

⚠️ **Scripts will DELETE the WSL database!**  
⚠️ **Always backup configuration first!**  
⚠️ **Test on a copy first if possible!**

## Support

Check logs in:
- `import_logs/` - Import operation logs
- `wsl_config_backup/` - Configuration backups
- Script output files (e.g., `verification_report_*.txt`)

