# Database Migration - Quick Start

## 🚀 Migrate Your Existing Database in 3 Steps

### Step 1: Export from Existing Database

```bash
cd DK670_Source/server
chmod +x export_database.sh

# From local MySQL
./export_database.sh --source-password=your_password

# From remote MySQL
./export_database.sh \
  --source-host=192.168.1.100 \
  --source-user=root \
  --source-password=your_password
```

This creates SQL files in `./database_backup/`:
- `DARKEDEN.sql` (your game data)
- `USERINFO.sql` (user statistics)

### Step 2: Import into New Database

```bash
chmod +x import_database.sh
./import_database.sh --target-password=your_password
```

The script will:
- Create databases if needed
- Import all tables and data
- Show progress

**Time:** 5-30 minutes (depending on database size)

### Step 3: Verify Migration

```bash
chmod +x verify_database.sh
./verify_database.sh
```

**Done!** Your database is migrated! ✅

---

## 📍 Common Scenarios

### Export from Remote Server

```bash
./export_database.sh \
  --source-host=your-server.com \
  --source-port=3306 \
  --source-user=admin \
  --source-password=pass
```

### Export Only Structure (No Data)

```bash
./export_database.sh --structure-only --source-password=pass
```

### Import and Replace Existing

```bash
./import_database.sh --drop-existing --target-password=pass
```

**⚠️ Warning:** This deletes existing data!

---

## ❓ Troubleshooting

**Can't connect?** Check:
- MySQL is running on source server
- Firewall allows port 3306
- User has proper permissions

**Import slow?** Normal for large databases (5-30 minutes)

**Errors?** See [DATABASE_MIGRATION.md](DATABASE_MIGRATION.md#troubleshooting)

---

## 📚 Full Documentation

- **Complete Guide:** [DATABASE_MIGRATION.md](DATABASE_MIGRATION.md)
- **Database Setup:** [DATABASE_SETUP.md](DATABASE_SETUP.md)

