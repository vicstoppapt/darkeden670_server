# MySQL Configuration - Quick Start Guide

**For:** Setting up MySQL 8.0 for external access (DBeaver)  
**Current Status:** MySQL 8.0.44 installed, bound to localhost only

---

## 🎯 Quick Summary

**Problem:** MySQL is only accessible from WSL, need DBeaver access from Windows  
**Solution:** Configure MySQL to listen on all interfaces + set user permissions

---

## ⚡ Fast Track (Automated)

### Step 1: Run Configuration Script
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/modernization/scripts
sudo bash configure_mysql_external_access.sh
```

This will:
- ✅ Backup your MySQL config
- ✅ Change bind-address from `127.0.0.1` to `0.0.0.0`
- ✅ Restart MySQL
- ✅ Verify it's listening correctly

### Step 2: Configure User Permissions

Connect to MySQL:
```bash
mysql -u root -p
```

Then run these SQL commands:
```sql
-- Create/update user for remote access
CREATE USER IF NOT EXISTS 'elcastle'@'%' IDENTIFIED BY 'elca005';

-- Grant permissions
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'%';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'%';

-- Use mysql_native_password for compatibility with old code
ALTER USER 'elcastle'@'%' IDENTIFIED WITH mysql_native_password BY 'elca005';

-- Apply changes
FLUSH PRIVILEGES;

-- Verify
SELECT user, host, plugin FROM mysql.user WHERE user = 'elcastle';
EXIT;
```

### Step 3: Get WSL IP Address
```bash
hostname -I
# Output example: 172.22.45.117
```

### Step 4: Connect from DBeaver

**Connection Settings:**
- **Host:** `172.22.45.117` (or whatever `hostname -I` shows)
- **Port:** `3306`
- **Database:** Leave empty (to see all) or `DARKEDEN` / `USERINFO`
- **Username:** `elcastle`
- **Password:** `elca005`

---

## 📊 Investigation Queries (After Connecting)

Once connected via DBeaver, run these to check database structure:

### Check Databases
```sql
SHOW DATABASES;
```

### Check DARKEDEN Tables
```sql
USE DARKEDEN;
SHOW TABLES;
SELECT COUNT(*) as table_count 
FROM information_schema.tables 
WHERE table_schema = 'DARKEDEN';
```

### Check USERINFO Tables
```sql
USE USERINFO;
SHOW TABLES;
SELECT COUNT(*) as table_count 
FROM information_schema.tables 
WHERE table_schema = 'USERINFO';
```

### Check Authentication Method
```sql
SELECT user, host, plugin 
FROM mysql.user 
WHERE user = 'elcastle';
```

**Expected:** `mysql_native_password` (for compatibility)

---

## 🆘 Troubleshooting

### "Access Denied" Error
- Check user exists: `SELECT user, host FROM mysql.user WHERE user = 'elcastle';`
- Re-run the GRANT commands from Step 2
- Verify password is correct

### "Can't Connect" Error
- Verify MySQL is listening: `sudo netstat -tlnp | grep :3306`
- Should show `0.0.0.0:3306`, not `127.0.0.1:3306`
- Check Windows Firewall (may need to allow port 3306)

### Connection Timeout
- Verify WSL IP: `hostname -I`
- Try pinging WSL from Windows: `ping 172.22.45.117` (replace with your IP)
- Check Windows Firewall rules

---

## 📝 What to Share

After configuration, please share:

1. **Table counts:**
   - How many tables in DARKEDEN?
   - How many tables in USERINFO?

2. **Authentication plugin:**
   - What plugin is `elcastle` user using?

3. **Any errors:**
   - If DBeaver connection fails, what error message?

---

**Full documentation:** See `MYSQL_INVESTIGATION.md` for detailed information

