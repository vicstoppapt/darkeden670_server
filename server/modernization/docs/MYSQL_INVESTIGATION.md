# MySQL Database Investigation & Configuration Guide

**Date:** Current Session  
**Purpose:** Investigate current MySQL setup and configure for external access (DBeaver)

---

## 🔍 Current Connection Code Analysis

### Connection Implementation
**Location:** `server/dev-workstation/src/server/database/Connection.cpp`

**Key Finding:** The code uses basic `mysql_real_connect()` with NO authentication plugin configuration:

```cpp
m_bConnected = ( mysql_real_connect( &m_Mysql, m_Host.c_str(), m_User.c_str(), 
                                     m_Password.c_str(), m_Database.c_str(), 
                                     m_Port , 0, 0 ) != NULL );
```

**Current State:**
- ✅ No `mysql_options()` calls for authentication
- ⚠️ Defaults to whatever MySQL client library supports
- ⚠️ May not work with MySQL 8's `caching_sha2_password` by default

### Database Configuration Files

All servers use these config keys:
- `DB_HOST` : 127.0.0.1
- `DB_DB` : DARKEDEN
- `DB_USER` : elcastle
- `DB_PASSWORD` : elca005
- `DB_PORT` : 3306

**Config Files:**
- `dev-workstation/conf/loginserver.conf`
- `dev-workstation/conf/sharedserver.conf`
- `dev-workstation/conf/gameserver.conf`

---

## 🗄️ Database Structure

### Databases Expected:
1. **DARKEDEN** - Main game database ✅ (User says they created this)
2. **USERINFO** - User information database ⚠️ (User says they had to "guess" this)

### SQL Files Found:
```
server/initdb/
  - USERINFO_modern.sql
  - DARKEDEN_modern.sql

server/database_backup/
  - DARKEDEN.sql
  - USERINFO.sql
  - database_1.sql
```

---

## 🔧 MySQL Configuration for External Access (WSL → Windows/DBeaver)

### Problem
MySQL in WSL is only accessible from within WSL by default. To access from Windows (DBeaver), we need to:
1. Make MySQL listen on all interfaces (0.0.0.0)
2. Configure user permissions for remote access
3. Ensure firewall allows connections

### Step 1: Check Current MySQL Status

**In WSL Terminal:**
```bash
# Check if MySQL is running
sudo systemctl status mysql
# OR
sudo service mysql status

# Check MySQL version
mysql --version

# Check what MySQL is listening on
sudo netstat -tlnp | grep :3306
# OR
sudo ss -tlnp | grep :3306
```

**Expected Output Analysis:**
- `127.0.0.1:3306` = Only localhost (WSL-only access)
- `0.0.0.0:3306` or `:::3306` = All interfaces (can access from Windows)

### Step 2: Find MySQL Configuration File

**Locations to check:**
```bash
# Common locations
/etc/mysql/mysql.conf.d/mysqld.cnf
/etc/mysql/my.cnf
~/.my.cnf

# Check which file MySQL is actually using
mysql --help | grep "Default options" -A 1
```

### Step 3: Configure MySQL to Listen on All Interfaces

**Edit MySQL config file:**
```bash
sudo nano /etc/mysql/mysql.conf.d/mysqld.cnf
```

**Find `bind-address` line and change:**
```ini
# BEFORE (only localhost):
bind-address = 127.0.0.1

# AFTER (all interfaces):
bind-address = 0.0.0.0
```

**Save and restart MySQL:**
```bash
sudo systemctl restart mysql
# OR
sudo service mysql restart
```

**Verify it's listening on all interfaces:**
```bash
sudo netstat -tlnp | grep :3306
# Should now show: 0.0.0.0:3306
```

### Step 4: Configure User for Remote Access

**Connect to MySQL:**
```bash
mysql -u root -p
```

**Create/Update user with remote access:**
```sql
-- Check current user and host
SELECT user, host FROM mysql.user WHERE user = 'elcastle';

-- If user doesn't exist, create it:
CREATE USER 'elcastle'@'%' IDENTIFIED BY 'elca005';

-- If user exists but only for localhost, grant access:
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'%';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'%';

-- If using MySQL 8, you may need to use mysql_native_password:
ALTER USER 'elcastle'@'%' IDENTIFIED WITH mysql_native_password BY 'elca005';

-- Apply changes
FLUSH PRIVILEGES;

-- Verify
SELECT user, host, plugin FROM mysql.user WHERE user = 'elcastle';
```

### Step 5: Get WSL IP Address for Windows Connection

**In WSL:**
```bash
# Get WSL IP address
hostname -I
# OR
ip addr show eth0 | grep inet
```

**In Windows PowerShell:**
```powershell
# Get WSL IP (alternative method)
wsl hostname -I
```

**Example output:** `172.x.x.x` (this is what you'll use in DBeaver)

---

## 🔌 Connecting with DBeaver

### Connection Settings:
- **Host:** `172.x.x.x` (WSL IP from Step 5) or `localhost` if configured
- **Port:** `3306`
- **Database:** `DARKEDEN` or `USERINFO`
- **Username:** `elcastle`
- **Password:** `elca005`

### Troubleshooting DBeaver Connection:

**Error: "Access denied"**
- Check user permissions (Step 4)
- Verify password
- Check if user exists for host '%'

**Error: "Can't connect to MySQL server"**
- Verify MySQL is listening on 0.0.0.0 (Step 3)
- Check WSL IP address is correct
- Windows Firewall might be blocking (see below)

**Error: "Connection timeout"**
- Check Windows Firewall rules
- Verify MySQL is actually running

---

## 🛡️ Windows Firewall Configuration

If connection still fails, Windows Firewall might be blocking:

**In Windows PowerShell (as Administrator):**
```powershell
# Allow WSL inbound on port 3306
New-NetFirewallRule -DisplayName "WSL MySQL" -Direction Inbound -LocalPort 3306 -Protocol TCP -Action Allow
```

**OR manually:**
1. Open Windows Defender Firewall
2. Advanced Settings
3. Inbound Rules → New Rule
4. Port → TCP → 3306
5. Allow connection
6. Apply to all profiles
7. Name: "WSL MySQL"

---

## 📊 Database Investigation Checklist

Use DBeaver or MySQL client to check:

### 1. Database Existence
```sql
SHOW DATABASES;
-- Should see: DARKEDEN, USERINFO
```

### 2. Table Structure (DARKEDEN)
```sql
USE DARKEDEN;
SHOW TABLES;
SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'DARKEDEN';
```

### 3. Table Structure (USERINFO)
```sql
USE USERINFO;
SHOW TABLES;
SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'USERINFO';
```

### 4. User Permissions
```sql
SHOW GRANTS FOR 'elcastle'@'%';
-- OR
SHOW GRANTS FOR 'elcastle'@'localhost';
```

### 5. MySQL Version & Authentication
```sql
SELECT VERSION();
SELECT user, host, plugin, authentication_string FROM mysql.user WHERE user = 'elcastle';
```

### 6. Character Set & Collation
```sql
SHOW VARIABLES LIKE 'character_set%';
SHOW VARIABLES LIKE 'collation%';
```

---

## 🔐 MySQL 8 Authentication Considerations

### Current Status
The code does NOT specify authentication plugin, so it relies on:
1. MySQL client library defaults
2. Server-side user plugin configuration

### For MySQL 8 Compatibility

**Option 1: Use mysql_native_password (Backward Compatible)**
```sql
ALTER USER 'elcastle'@'%' IDENTIFIED WITH mysql_native_password BY 'elca005';
```

**Option 2: Update Code to Support caching_sha2_password (Future)**
This requires code changes in `Connection.cpp`:
```cpp
mysql_options(&m_Mysql, MYSQL_DEFAULT_AUTH, "caching_sha2_password");
```

**Recommendation:** Start with Option 1 (mysql_native_password) for compatibility, then upgrade to Option 2 as part of MySQL 8 migration.

---

## 📝 Quick Reference Commands

### Check MySQL Status
```bash
sudo systemctl status mysql
mysql --version
sudo netstat -tlnp | grep :3306
```

### Connect to MySQL
```bash
mysql -u elcastle -pelca005
# OR
mysql -u root -p
```

### Common SQL Queries
```sql
-- Show databases
SHOW DATABASES;

-- Show tables in database
USE DARKEDEN;
SHOW TABLES;

-- Show user info
SELECT user, host, plugin FROM mysql.user;

-- Show grants
SHOW GRANTS FOR 'elcastle'@'%';
```

---

## ✅ Next Steps

1. **Run Investigation Commands** (Steps 1-2)
   - Check MySQL version
   - Check bind-address
   - Locate config file

2. **Share Results** (via DBeaver or terminal output)
   - MySQL version
   - Current bind-address setting
   - Database structure (table counts)
   - User authentication plugin

3. **Configure External Access** (if needed)
   - Update bind-address
   - Configure user permissions
   - Test DBeaver connection

4. **Document Findings**
   - Actual database structure
   - Missing tables (if any)
   - Authentication method being used

---

## 🆘 Troubleshooting

### MySQL won't start after config change
```bash
# Check error log
sudo tail -f /var/log/mysql/error.log

# Test config file syntax
sudo mysqld --help --verbose | head -1
sudo mysqld_safe --help
```

### Can't connect even after configuration
1. Verify MySQL is running: `sudo systemctl status mysql`
2. Check bind-address: `sudo netstat -tlnp | grep :3306`
3. Check user exists: `SELECT user, host FROM mysql.user;`
4. Check Windows Firewall
5. Try connecting from WSL first: `mysql -h 127.0.0.1 -u elcastle -p`

---

**Ready for investigation! Please share the results from Steps 1-2 and database structure info!** 🚀

