# MySQL External Access Configuration - Step by Step

## Quick Setup

### Step 1: Run the Configuration Script

Open WSL terminal and run:

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/modernization/scripts
sudo bash configure_mysql_external_access.sh
```

**What it does:**
- Backs up your MySQL config (safety first!)
- Changes bind-address from `127.0.0.1` to `0.0.0.0`
- Restarts MySQL
- Verifies MySQL is listening correctly

**Expected output:** Script will show progress and confirm each step.

---

### Step 2: Configure User Permissions

After the script completes, you need to set up the user for remote access:

```bash
mysql -u root -p
```

Enter your MySQL root password when prompted.

Then run these SQL commands (copy and paste the whole block):

```sql
-- Create/update user for remote access (from any host)
CREATE USER IF NOT EXISTS 'elcastle'@'%' IDENTIFIED BY 'elca005';

-- Grant permissions on both databases
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'%';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'%';

-- Use mysql_native_password for compatibility with old code
ALTER USER 'elcastle'@'%' IDENTIFIED WITH mysql_native_password BY 'elca005';

-- Apply all changes
FLUSH PRIVILEGES;

-- Verify the user was created correctly
SELECT user, host, plugin FROM mysql.user WHERE user = 'elcastle';

-- Exit MySQL
EXIT;
```

**Expected output:** You should see the `elcastle` user with host `%` and plugin `mysql_native_password`.

---

### Step 3: Get WSL IP Address

```bash
hostname -I
```

**Save this IP address** - you'll need it for DBeaver connection.

Example output: `172.22.45.117` (your IP may be different)

---

### Step 4: Configure Windows Firewall (if needed)

If DBeaver connection fails with timeout, you may need to allow port 3306 in Windows Firewall.

**In Windows PowerShell (Run as Administrator):**

```powershell
New-NetFirewallRule -DisplayName "WSL MySQL" -Direction Inbound -LocalPort 3306 -Protocol TCP -Action Allow
```

**OR manually:**
1. Open Windows Defender Firewall
2. Advanced Settings → Inbound Rules → New Rule
3. Port → TCP → Specific local ports: `3306`
4. Allow the connection
5. Apply to all profiles
6. Name it: "WSL MySQL"

---

### Step 5: Connect with DBeaver

**Connection Settings:**
- **Host:** `<WSL_IP>` (from Step 3, e.g., `172.22.45.117`)
- **Port:** `3306`
- **Database:** Leave empty (to see all databases) or `DARKEDEN` / `USERINFO`
- **Username:** `elcastle`
- **Password:** `elca005`
- **Driver:** MySQL 8 (or default MySQL driver)

Click "Test Connection" - should succeed!

---

### Step 6: Investigate Database Structure

Once connected, run these queries to document the database structure:

```sql
-- Check all databases
SHOW DATABASES;

-- Check DARKEDEN tables
USE DARKEDEN;
SHOW TABLES;
SELECT COUNT(*) as table_count 
FROM information_schema.tables 
WHERE table_schema = 'DARKEDEN';

-- Check USERINFO tables
USE USERINFO;
SHOW TABLES;
SELECT COUNT(*) as table_count 
FROM information_schema.tables 
WHERE table_schema = 'USERINFO';
```

**Please share:**
- Table count for DARKEDEN
- Table count for USERINFO
- List of tables in USERINFO (since you mentioned having to "guess" it)

---

## Troubleshooting

### Script fails with "permission denied"
- Make sure you're using `sudo`
- Check you're in the correct directory

### MySQL won't start after script runs
- Check error log: `sudo tail -f /var/log/mysql/error.log`
- Restore backup: The script creates a backup file in the same directory

### "Access denied" when connecting from DBeaver
- Re-run Step 2 (user permissions)
- Check user exists: `SELECT user, host FROM mysql.user WHERE user = 'elcastle';`
- Verify password is correct

### "Can't connect" from DBeaver
- Verify MySQL is listening: `sudo netstat -tlnp | grep :3306`
- Should show `0.0.0.0:3306`, not `127.0.0.1:3306`
- Check Windows Firewall (Step 4)
- Verify WSL IP: `hostname -I`

### Connection timeout
- Try pinging WSL from Windows: `ping <WSL_IP>`
- Check Windows Firewall rules
- Verify MySQL is running: `sudo systemctl status mysql`

---

## What's Next?

After successful configuration and connection:

1. ✅ Document database structure
2. ✅ Identify missing/incomplete tables
3. ✅ Plan MySQL 8 code compatibility updates
4. ✅ Test server connections to MySQL

---

**Ready to start? Run Step 1 now!** 🚀

