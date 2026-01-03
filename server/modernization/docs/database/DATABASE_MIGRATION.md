# Database Migration Guide

Complete guide for migrating your existing DarkEden database to a new MySQL server.

---

## 📋 Table of Contents

1. [Overview](#overview)
2. [Quick Migration](#quick-migration)
3. [Step-by-Step Migration](#step-by-step-migration)
4. [Advanced Options](#advanced-options)
5. [Troubleshooting](#troubleshooting)

---

## 🎯 Overview

If you have an existing DarkEden database on another MySQL server (or the same server), you can easily migrate it to your new setup using the export and import scripts.

### What Gets Migrated

- ✅ **Database Structure** - All tables, indexes, constraints
- ✅ **Database Data** - All rows, records, player data
- ✅ **Stored Procedures** - If any exist
- ✅ **Triggers** - If any exist

### Migration Process

```
Existing MySQL Server          New MySQL Server
     (Source)                      (Target)
        │                              │
        │  1. Export                  │
        ├─────────────────────────────┤
        │  (SQL dump files)           │
        │                              │
        │  2. Import                  │
        ├─────────────────────────────>│
        │                              │
        │                         Ready!
```

---

## ⚡ Quick Migration

### Step 1: Export from Existing Database

```bash
cd DK670_Source/server
chmod +x export_database.sh

# Export from local MySQL
./export_database.sh --source-password=your_root_password

# OR export from remote MySQL
./export_database.sh \
  --source-host=192.168.1.100 \
  --source-user=root \
  --source-password=your_password
```

This creates SQL dump files in `./database_backup/`:
- `DARKEDEN.sql`
- `USERINFO.sql`

### Step 2: Import into New Database

```bash
chmod +x import_database.sh

# Import into local MySQL
./import_database.sh --target-password=your_root_password
```

The script will:
- Create databases if they don't exist
- Import all tables and data
- Show progress and verify import

### Step 3: Verify Migration

```bash
chmod +x verify_database.sh
./verify_database.sh
```

**Done!** Your database is migrated and ready to use.

---

## 📝 Step-by-Step Migration

### Scenario 1: Export from Remote MySQL Server

If your existing database is on a different server:

```bash
# Export from remote server
./export_database.sh \
  --source-host=192.168.1.100 \
  --source-port=3306 \
  --source-user=root \
  --source-password=remote_password \
  --output-dir=./database_backup
```

**Note:** Make sure:
- Remote MySQL allows connections from your IP
- Firewall allows port 3306
- User has proper permissions

### Scenario 2: Export from Local MySQL (Different Instance)

If you have multiple MySQL instances on the same machine:

```bash
# Export from different port
./export_database.sh \
  --source-port=3307 \
  --source-password=password
```

### Scenario 3: Export Only Structure (No Data)

Useful for creating a fresh database structure:

```bash
./export_database.sh \
  --structure-only \
  --source-password=password
```

### Scenario 4: Export Only Data (No Structure)

Useful for updating data in existing tables:

```bash
./export_database.sh \
  --data-only \
  --source-password=password
```

### Scenario 5: Import with Database Replacement

If you want to completely replace existing databases:

```bash
./import_database.sh \
  --drop-existing \
  --target-password=password
```

**⚠️ Warning:** This will delete all existing data in the target databases!

---

## 🔧 Advanced Options

### Export Options

| Option | Description | Example |
|--------|-------------|---------|
| `--source-host` | MySQL server hostname/IP | `--source-host=192.168.1.100` |
| `--source-port` | MySQL server port | `--source-port=3306` |
| `--source-user` | MySQL username | `--source-user=admin` |
| `--source-password` | MySQL password | `--source-password=mypass` |
| `--output-dir` | Output directory | `--output-dir=./backups` |
| `--databases` | Specific databases | `--databases=DARKEDEN,USERINFO` |
| `--structure-only` | Export structure only | `--structure-only` |
| `--data-only` | Export data only | `--data-only` |

### Import Options

| Option | Description | Example |
|--------|-------------|---------|
| `--target-host` | Target MySQL hostname/IP | `--target-host=127.0.0.1` |
| `--target-port` | Target MySQL port | `--target-port=3306` |
| `--target-user` | Target MySQL username | `--target-user=root` |
| `--target-password` | Target MySQL password | `--target-password=mypass` |
| `--input-dir` | Input directory | `--input-dir=./database_backup` |
| `--files` | Specific files to import | `--files=DARKEDEN.sql` |
| `--drop-existing` | Drop databases first | `--drop-existing` |
| `--create-databases` | Create if missing | `--create-databases` |

### Complete Migration Example

```bash
# Step 1: Export from old server
./export_database.sh \
  --source-host=old-server.example.com \
  --source-user=darkeden_user \
  --source-password=old_password \
  --output-dir=./migration_backup

# Step 2: Copy files to new server (if needed)
# scp -r ./migration_backup user@new-server:/path/to/server/

# Step 3: Import to new server
./import_database.sh \
  --target-host=127.0.0.1 \
  --target-user=root \
  --target-password=new_password \
  --input-dir=./migration_backup \
  --drop-existing

# Step 4: Verify
./verify_database.sh
```

---

## 🔍 Troubleshooting

### Issue: "Access denied" when exporting

**Solution:**
- Verify username and password are correct
- Check user has SELECT privilege on databases
- For remote connections, ensure user can connect from your IP:
  ```sql
  GRANT ALL PRIVILEGES ON *.* TO 'user'@'your_ip' IDENTIFIED BY 'password';
  FLUSH PRIVILEGES;
  ```

### Issue: "Can't connect to MySQL server"

**Solution:**
- Check if MySQL is running on source server
- Verify hostname/IP and port are correct
- Check firewall rules (port 3306)
- For remote connections, ensure MySQL allows remote connections:
  ```bash
  # Edit /etc/mysql/my.cnf
  bind-address = 0.0.0.0  # Instead of 127.0.0.1
  ```

### Issue: Export file is very large

**Solution:**
- This is normal for DARKEDEN database (can be several GB)
- Ensure you have enough disk space
- Consider compressing: `gzip DARKEDEN.sql`
- For compressed files, use: `zcat DARKEDEN.sql.gz | mysql ...`

### Issue: Import is very slow

**Solution:**
- Large databases take time (5-30 minutes for DARKEDEN)
- This is normal, be patient
- Check disk I/O: `iostat -x 1`
- Consider importing during off-peak hours

### Issue: "Table already exists" errors

**Solution:**
- Use `--drop-existing` flag to replace databases
- Or manually drop databases first:
  ```sql
  DROP DATABASE DARKEDEN;
  DROP DATABASE USERINFO;
  ```

### Issue: Character encoding problems

**Solution:**
- Ensure both servers use utf8mb4
- Check exported file encoding: `file -i DARKEDEN.sql`
- Re-export with explicit charset:
  ```bash
  mysqldump --default-character-set=utf8mb4 ...
  ```

### Issue: Import fails partway through

**Solution:**
- Check MySQL error log: `/var/log/mysql/error.log`
- Verify disk space: `df -h`
- Check MySQL max_allowed_packet setting:
  ```sql
  SET GLOBAL max_allowed_packet=1073741824;  -- 1GB
  ```
- Try importing in smaller chunks (structure first, then data)

---

## 📊 Migration Checklist

Before migration:
- [ ] Backup existing database (if you want to keep it)
- [ ] Verify source MySQL is accessible
- [ ] Check disk space on both servers
- [ ] Ensure target MySQL is running
- [ ] Have MySQL credentials ready

During migration:
- [ ] Export completes successfully
- [ ] SQL files are created in output directory
- [ ] Verify file sizes are reasonable
- [ ] Import completes without errors
- [ ] Check import logs for warnings

After migration:
- [ ] Run verification script
- [ ] Check table counts match
- [ ] Test database connections
- [ ] Update server configuration if needed
- [ ] Test server startup

---

## 🔐 Security Considerations

1. **Passwords**
   - Don't use `--password` in scripts (use `-p` to prompt)
   - Use strong passwords for production
   - Consider using MySQL config files instead

2. **Network Security**
   - Use SSH tunnel for remote exports:
     ```bash
     ssh -L 3306:localhost:3306 user@remote-server
     ```
   - Then connect to `127.0.0.1:3306` locally

3. **File Permissions**
   - SQL dump files contain sensitive data
   - Set proper permissions: `chmod 600 *.sql`
   - Delete dump files after successful migration

4. **Backup Before Migration**
   - Always backup before importing
   - Keep backups until migration is verified

---

## 💡 Tips & Best Practices

1. **Test First**
   - Test migration on a development server first
   - Verify data integrity after migration

2. **Incremental Migration**
   - Export structure first: `--structure-only`
   - Then export data: `--data-only`
   - Import separately to catch issues early

3. **Compression**
   - Compress large SQL files: `gzip DARKEDEN.sql`
   - Saves space and transfer time
   - Import: `zcat DARKEDEN.sql.gz | mysql ...`

4. **Monitoring**
   - Monitor disk space during export/import
   - Check MySQL process list: `SHOW PROCESSLIST;`
   - Watch import progress in another terminal

5. **Verification**
   - Always run `verify_database.sh` after import
   - Compare table counts between source and target
   - Spot-check some data manually

---

## 📞 Next Steps

After successful migration:

1. ✅ Run `verify_database.sh` to confirm everything works
2. ✅ Update server configuration files if needed
3. ✅ Test server connections to database
4. ✅ Start servers and verify they connect properly
5. ✅ Test with a client connection

For server setup, see [README.md](README.md).

---

**Last Updated:** December 21, 2025  
**Version:** DarkEden v670

