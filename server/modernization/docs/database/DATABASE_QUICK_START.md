# Database Setup - Quick Start Guide

## 🚀 Fastest Way to Set Up Database

### Step 1: Run the Setup Script

```bash
cd DK670_Source/server
chmod +x database_setup.sh
./database_setup.sh
```

The script will:
- Prompt for MySQL root password
- Create databases (DARKEDEN, USERINFO)
- Create user (elcastle) with password (elca005)
- Configure SQL mode
- Import all schema files
- Verify everything works

**Time:** 5-15 minutes (mostly waiting for schema import)

### Step 2: Verify Setup

```bash
chmod +x verify_database.sh
./verify_database.sh
```

This checks:
- Database connections work
- Tables are imported correctly
- Configuration matches server files

### Step 3: You're Done! ✅

Your database is now ready for the DarkEden server!

---

## 📋 What You Need

1. **MySQL/MariaDB installed and running**
   ```bash
   sudo systemctl start mariadb
   ```

2. **MySQL root password** (you'll be prompted)

3. **SQL schema files** (should be in `server/initdb/`):
   - `DARKEDEN.sql`
   - `USERINFO.sql`

---

## 🔧 Alternative: Manual Setup

If the script doesn't work, see [DATABASE_SETUP.md](DATABASE_SETUP.md) for manual step-by-step instructions.

---

## ❓ Troubleshooting

**Script fails?** Check [DATABASE_SETUP.md](DATABASE_SETUP.md#troubleshooting)

**Connection errors?** Make sure MySQL is running:
```bash
sudo systemctl status mariadb
```

**Schema import slow?** This is normal - DARKEDEN.sql is large and takes 5-15 minutes.

---

## 📚 Full Documentation

- **Complete Guide:** [DATABASE_SETUP.md](DATABASE_SETUP.md)
- **Server Setup:** [README.md](README.md)

