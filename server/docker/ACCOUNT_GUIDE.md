# DarkEden v670 - Account Management Guide

## 📋 Overview

This guide explains how to create and manage player accounts in DarkEden v670, including regular accounts and Game Master (GM) accounts.

## 🔐 Account Types

The `Author` field in the `Player` table determines account privileges:

- **Author = 0**: Administrator (full privileges)
- **Author = 1**: Game Master (GM) - special privileges for game management
- **Author = 2**: Normal Player (default)

## 📝 Creating Accounts

### Method 1: Using SQL Scripts (Recommended)

#### Create Test Account (Normal User)
```bash
cd /mnt/c/games/DarkEdenv670/server/docker
mysql -u elcastle -p'elca005' -h 127.0.0.1 DARKEDEN < create-test-account.sql
```

**Default Test Account:**
- Username: `test`
- Password: `test123`
- Type: Normal Player (Author = 2)

#### Create GM Account
```bash
cd /mnt/c/games/DarkEdenv670/server/docker
mysql -u elcastle -p'elca005' -h 127.0.0.1 DARKEDEN < create-gm-account.sql
```

**Default GM Account:**
- Username: `gm`
- Password: `gm123`
- Type: Game Master (Author = 1)

### Method 2: Create Account via Client

You can also create accounts through the game client's registration screen. The client will send a registration request to the server, which will create the account in the database.

### Method 3: Manual SQL Insert

```sql
USE DARKEDEN;

INSERT INTO Player (
    PlayerID,
    Password,
    Name,
    Sex,
    SSN,
    Pub,
    CurrentWorldID,
    CurrentServerGroupID,
    LogOn,
    Access,
    Author,
    -- ... other required fields
) VALUES (
    'yourusername',
    PASSWORD('yourpassword'),
    'YourCharacterName',
    'MALE',
    '1234567890123',  -- Must be unique!
    'PRIVATE',
    1,
    0,
    'LOGOFF',
    'ALLOW',
    2,  -- 2 = normal, 1 = GM, 0 = admin
    -- ... other required values
);
```

## 📊 List All Accounts

```bash
cd /mnt/c/games/DarkEdenv670/server/docker
bash list-accounts.sh
```

Or manually:
```bash
mysql -u elcastle -p'elca005' -h 127.0.0.1 DARKEDEN -e "
SELECT 
    PlayerID AS 'Username',
    Name AS 'Character Name',
    CASE Author
        WHEN 0 THEN 'Admin'
        WHEN 1 THEN 'GM'
        WHEN 2 THEN 'Normal'
        ELSE 'Unknown'
    END AS 'Account Type',
    Access AS 'Status'
FROM Player
ORDER BY Author ASC, PlayerID ASC;"
```

## 🔑 Check Existing Accounts

```bash
mysql -u elcastle -p'elca005' -h 127.0.0.1 DARKEDEN -e "
SELECT PlayerID, Name, Author, Access FROM Player LIMIT 20;"
```

## ⚙️ Change Account Type (Make User GM)

```sql
USE DARKEDEN;

-- Make a user a GM
UPDATE Player SET Author = 1 WHERE PlayerID = 'username';

-- Make a user Admin
UPDATE Player SET Author = 0 WHERE PlayerID = 'username';

-- Make a user Normal
UPDATE Player SET Author = 2 WHERE PlayerID = 'username';
```

## 🔄 Reset Password

```sql
USE DARKEDEN;

-- Reset password for a user
UPDATE Player SET Password = PASSWORD('newpassword') WHERE PlayerID = 'username';
```

## 🚫 Ban/Unban Account

```sql
USE DARKEDEN;

-- Ban account
UPDATE Player SET Access = 'DENY' WHERE PlayerID = 'username';

-- Unban account
UPDATE Player SET Access = 'ALLOW' WHERE PlayerID = 'username';
```

## 📋 Required Fields for Account Creation

When creating an account manually, you must provide:

- `PlayerID` - Username (varchar(50), PRIMARY KEY)
- `Password` - Encrypted password (use `PASSWORD('plaintext')`)
- `Name` - Character name (varchar(20))
- `SSN` - Social Security Number (must be unique, varchar(20))
- `Sex` - 'MALE' or 'FEMALE'
- `Pub` - 'PRIVATE' or 'PUBLIC'
- `CurrentWorldID` - Usually 1
- `CurrentServerGroupID` - Usually 0
- `LogOn` - 'LOGOFF', 'LOGON', or 'GAME'
- `Access` - 'ALLOW', 'DENY', 'WAIT', or 'OUT'
- `Author` - 0 (admin), 1 (GM), or 2 (normal)

## 🎮 GM vs Normal Users

### Normal Users (Author = 2)
- Standard gameplay
- No special privileges
- Cannot use GM commands

### Game Masters (Author = 1)
- Can use GM commands (if implemented in server)
- May have special chat privileges
- Can access restricted areas
- Can manage players

### Administrators (Author = 0)
- Full server access
- Highest privilege level
- Can manage everything

## ⚠️ Important Notes

1. **SSN Must Be Unique**: Each account must have a unique SSN (Social Security Number). This is used as a unique identifier.

2. **Password Encryption**: Always use MySQL's `PASSWORD()` function to encrypt passwords:
   ```sql
   Password = PASSWORD('plaintextpassword')
   ```

3. **Account Status**: The `Access` field controls if an account can log in:
   - `ALLOW` - Account can log in
   - `DENY` - Account is banned
   - `WAIT` - Account pending approval
   - `OUT` - Account disabled

4. **Login Status**: The `LogOn` field tracks current status:
   - `LOGOFF` - Not logged in
   - `LOGON` - Logged into login server
   - `GAME` - In game

## 🔍 Quick Reference

### Default Test Accounts

| Username | Password | Type | Author |
|----------|----------|------|--------|
| test | test123 | Normal | 2 |
| gm | gm123 | GM | 1 |

### Common Commands

```bash
# List accounts
bash list-accounts.sh

# Create test account
mysql -u elcastle -p'elca005' -h 127.0.0.1 DARKEDEN < create-test-account.sql

# Create GM account
mysql -u elcastle -p'elca005' -h 127.0.0.1 DARKEDEN < create-gm-account.sql

# Check specific account
mysql -u elcastle -p'elca005' -h 127.0.0.1 DARKEDEN -e "SELECT * FROM Player WHERE PlayerID='test';"
```

## 📚 Related Files

- `create-test-account.sql` - Script to create normal test account
- `create-gm-account.sql` - Script to create GM account
- `list-accounts.sh` - Script to list all accounts

