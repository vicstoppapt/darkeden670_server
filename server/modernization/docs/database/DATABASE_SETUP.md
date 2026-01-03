# DarkEden v670 - Database Setup Guide

Complete guide for setting up the MySQL/MariaDB database for DarkEden v670 server.

---

## 📋 Table of Contents

1. [Quick Start](#quick-start)
2. [Prerequisites](#prerequisites)
3. [Automatic Setup](#automatic-setup)
4. [Manual Setup](#manual-setup)
5. [Migrating Existing Database](#migrating-existing-database)
6. [Verification](#verification)
7. [Troubleshooting](#troubleshooting)
8. [Configuration Reference](#configuration-reference)

---

## ⚡ Quick Start

For the fastest setup, use the automated script:

```bash
cd DK670_Source/server
chmod +x database_setup.sh
./database_setup.sh
```

The script will:
- ✅ Check if MySQL/MariaDB is running
- ✅ Create DARKEDEN and USERINFO databases
- ✅ Create `elcastle` user with proper permissions
- ✅ Configure SQL mode for DarkEden compatibility
- ✅ Import database schema from SQL files
- ✅ Verify the setup

**Expected time:** 5-15 minutes (depending on schema import)

---

## 🔧 Prerequisites

### Required Software

1. **MySQL 5.7+ or MariaDB 10.3+**
   ```bash
   # Ubuntu/Debian
   sudo apt update
   sudo apt install mariadb-server mariadb-client
   
   # Start MySQL service
   sudo systemctl start mariadb
   sudo systemctl enable mariadb
   ```

2. **MySQL Root Access**
   - You need the MySQL root password
   - If you just installed MySQL, run: `sudo mysql_secure_installation`

### Required Files

The setup script expects SQL schema files in one of these locations:
- `server/initdb/DARKEDEN.sql`
- `server/initdb/USERINFO.sql`

If these files are in a different location, you can import them manually (see Manual Setup section).

---

## 🤖 Automatic Setup

### Using the Setup Script

The `database_setup.sh` script automates the entire database setup process.

#### Basic Usage

```bash
./database_setup.sh
```

This will:
- Prompt for MySQL root password
- Use default password `elca005` for `elcastle` user
- Import all SQL schema files

#### Advanced Usage

```bash
# Specify root password
./database_setup.sh --root-password=your_root_password

# Use custom password for elcastle user
./database_setup.sh --db-password=your_custom_password

# Skip schema import (if you want to import manually later)
./database_setup.sh --skip-import

# Combine options
./database_setup.sh --root-password=rootpass --db-password=elca005
```

#### Script Options

| Option | Description | Default |
|--------|-------------|---------|
| `--root-password=PASSWORD` | MySQL root password | (prompts if not provided) |
| `--db-password=PASSWORD` | Password for elcastle user | `elca005` |
| `--skip-import` | Skip importing SQL schema files | `false` |
| `--help` | Show help message | - |

### What the Script Does

1. **Checks MySQL Service**
   - Verifies MySQL/MariaDB is running
   - Attempts to start if not running

2. **Creates Databases**
   - Creates `DARKEDEN` database (main game database)
   - Creates `USERINFO` database (user account information)
   - Uses `utf8mb4` character set for better compatibility

3. **Creates Database User**
   - Creates `elcastle` user for localhost and remote connections
   - Grants all privileges on both databases
   - Uses password from config or `elca005` by default

4. **Configures SQL Mode**
   - Sets SQL mode compatible with DarkEden
   - Removes `NO_ZERO_DATE` and `STRICT_TRANS_TABLES` restrictions

5. **Imports Schema**
   - Imports `USERINFO.sql` into USERINFO database
   - Imports `DARKEDEN.sql` into DARKEDEN database
   - Shows progress during import

6. **Verifies Setup**
   - Tests database connections
   - Counts tables in each database
   - Reports success or issues

---

## 📝 Manual Setup

If you prefer to set up the database manually, follow these steps:

### Step 1: Connect to MySQL

```bash
mysql -u root -p
```

Enter your MySQL root password when prompted.

### Step 2: Create Databases

```sql
CREATE DATABASE DARKEDEN CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE USERINFO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### Step 3: Create User and Grant Privileges

```sql
CREATE USER 'elcastle'@'localhost' IDENTIFIED BY 'elca005';
CREATE USER 'elcastle'@'%' IDENTIFIED BY 'elca005';

GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'localhost';
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'%';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'%';

FLUSH PRIVILEGES;
EXIT;
```

**⚠️ Security Note:** Change `elca005` to a strong password in production!

### Step 4: Configure SQL Mode

```bash
mysql -u root -p
```

```sql
SET GLOBAL sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
EXIT;
```

**Note:** For permanent changes, edit `/etc/mysql/my.cnf` or `/etc/mysql/mariadb.conf.d/50-server.cnf`:

```ini
[mysqld]
sql_mode = "ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION"
```

Then restart MySQL:
```bash
sudo systemctl restart mariadb
```

### Step 5: Import Schema Files

```bash
# Import USERINFO schema
mysql -u elcastle -pelca005 USERINFO < server/initdb/USERINFO.sql

# Import DARKEDEN schema (this takes several minutes)
mysql -u elcastle -pelca005 DARKEDEN < server/initdb/DARKEDEN.sql
```

**Note:** The DARKEDEN.sql file is large (11,000+ lines) and may take 5-15 minutes to import.

---

## 🔄 Migrating Existing Database

If you have an existing DarkEden database on another MySQL server, you can easily migrate it:

### Quick Migration

```bash
# Step 1: Export from existing database
./export_database.sh --source-host=your_server --source-password=password

# Step 2: Import into new database
./import_database.sh --target-password=password

# Step 3: Verify
./verify_database.sh
```

**For complete migration guide, see [DATABASE_MIGRATION.md](DATABASE_MIGRATION.md)**

The migration scripts can:
- ✅ Export from remote MySQL servers
- ✅ Export structure only or data only
- ✅ Import with automatic database creation
- ✅ Handle large databases efficiently

---

## ✅ Verification

### Test Database Connection

```bash
# Test DARKEDEN database
mysql -u elcastle -pelca005 DARKEDEN -e "SELECT 1;"

# Test USERINFO database
mysql -u elcastle -pelca005 USERINFO -e "SELECT 1;"
```

Both commands should return `1` if the connection works.

### Check Tables

```bash
# Count tables in DARKEDEN
mysql -u elcastle -pelca005 DARKEDEN -e "SHOW TABLES;" | wc -l

# Count tables in USERINFO
mysql -u elcastle -pelca005 USERINFO -e "SHOW TABLES;" | wc -l
```

Expected results:
- **DARKEDEN**: 200+ tables (game data, items, characters, etc.)
- **USERINFO**: 5 tables (LoginData, LoginPlayerData, LogoutPlayerData, UserStat, UserStatus)

### List Key Tables

```bash
# Show DARKEDEN tables
mysql -u elcastle -pelca005 DARKEDEN -e "SHOW TABLES;"

# Show USERINFO tables
mysql -u elcastle -pelca005 USERINFO -e "SHOW TABLES;"
```

### Verify Server Configuration

Ensure your server configuration files match the database credentials:

**gameserver.conf, loginserver.conf, sharedserver.conf:**
```
DB_HOST : 127.0.0.1
DB_DB : DARKEDEN
DB_USER : elcastle
DB_PASSWORD : elca005
DB_PORT : 3306
```

---

## 🔍 Troubleshooting

### Issue: "Access denied for user 'root'@'localhost'"

**Solution:**
- Verify you're using the correct root password
- If you forgot the root password, reset it:
  ```bash
  sudo systemctl stop mariadb
  sudo mysqld_safe --skip-grant-tables &
  mysql -u root
  ```
  Then follow MySQL password reset procedures.

### Issue: "Can't connect to local MySQL server"

**Solution:**
```bash
# Check if MySQL is running
sudo systemctl status mariadb

# Start MySQL if not running
sudo systemctl start mariadb

# Enable auto-start on boot
sudo systemctl enable mariadb
```

### Issue: "Table doesn't exist" or "Unknown database"

**Solution:**
- Verify schema files were imported successfully
- Re-import the schema files:
  ```bash
  mysql -u elcastle -pelca005 DARKEDEN < server/initdb/DARKEDEN.sql
  mysql -u elcastle -pelca005 USERINFO < server/initdb/USERINFO.sql
  ```

### Issue: "SQL syntax error" or "Invalid default value"

**Solution:**
- Ensure SQL mode is configured correctly (see Step 4 in Manual Setup)
- Check MySQL version compatibility (MySQL 5.7+ or MariaDB 10.3+)

### Issue: "Permission denied" for elcastle user

**Solution:**
- Re-grant privileges:
  ```sql
  GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';
  GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'localhost';
  FLUSH PRIVILEGES;
  ```

### Issue: Schema import is very slow

**Solution:**
- This is normal for DARKEDEN.sql (large file with many tables)
- Be patient, it can take 5-15 minutes
- Check disk space: `df -h`
- Check MySQL is not in safe mode

### Issue: "Character set mismatch" warnings

**Solution:**
- These warnings are usually harmless
- The databases are created with `utf8mb4` for compatibility
- Old SQL files may use `latin1`, which is fine for DarkEden

---

## 📚 Configuration Reference

### Database Credentials

| Setting | Value | Description |
|---------|-------|-------------|
| **Database Host** | `127.0.0.1` | Local MySQL server |
| **Database Port** | `3306` | Default MySQL port |
| **DARKEDEN Database** | `DARKEDEN` | Main game database |
| **USERINFO Database** | `USERINFO` | User account database |
| **Database User** | `elcastle` | Database user for servers |
| **Database Password** | `elca005` | Default password (change in production!) |

### Server Configuration Files

Update these files to match your database setup:

- `dev-workstation/conf/gameserver.conf`
- `dev-workstation/conf/loginserver.conf`
- `dev-workstation/conf/sharedserver.conf`

### SQL Mode Configuration

DarkEden requires a relaxed SQL mode. The setup script configures:

```sql
sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION'
```

This removes:
- `NO_ZERO_DATE` - Allows '0000-00-00' dates
- `STRICT_TRANS_TABLES` - Allows invalid data in some cases

### Database Structure

**DARKEDEN Database:**
- Contains all game data (characters, items, guilds, etc.)
- 200+ tables
- Main database used by all servers

**USERINFO Database:**
- Contains login/logout statistics
- User demographic data
- Server status information
- 5 tables

---

## 🔐 Security Recommendations

1. **Change Default Password**
   - The default password `elca005` should be changed in production
   - Use a strong, unique password

2. **Restrict User Access**
   - Consider using `'elcastle'@'localhost'` only if servers are on the same machine
   - Remove `'elcastle'@'%'` if remote access is not needed

3. **Firewall Configuration**
   - Only allow MySQL connections from trusted IPs
   - Use firewall rules to restrict port 3306 access

4. **Regular Backups**
   - Set up automated database backups
   - Test backup restoration procedures

---

## 📞 Next Steps

After database setup is complete:

1. ✅ Verify database connection from server configuration
2. ✅ Start LoginServer (must be first)
3. ✅ Start SharedServer (must be second)
4. ✅ Start GameServer (must be last)
5. ✅ Check server logs for database connection messages

For server startup instructions, see `README.md`.

---

## 📝 Additional Notes

- The SQL schema files are large and may take time to import
- Some warnings during import are normal (character set, etc.)
- The database setup is a one-time process (unless you need to reset)
- Always backup your database before making changes

---

**Last Updated:** December 21, 2025  
**Version:** DarkEden v670

