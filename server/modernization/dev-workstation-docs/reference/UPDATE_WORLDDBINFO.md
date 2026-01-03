# Update WorldDBInfo Configuration

The WorldDBInfo table needs to be reconfigured for your WSL setup after importing the database dump.

## Quick Update (Recommended)

Run this SQL script manually in your WSL terminal:

```bash
# Connect to MySQL
mysql -u root -p DARKEDEN

# Then run:
```

```sql
-- Update all world entries to use localhost WSL configuration
UPDATE DARKEDEN.WorldDBInfo w SET
    w.Host = '127.0.0.1',
    w.DB = 'DARKEDEN',
    w.User = 'elcastle',
    w.Password = 'elca005',
    w.Port = 3306
WHERE w.WorldID IN (0, 1, 2, 3);

-- Verify the update
SELECT w.* FROM DARKEDEN.WorldDBInfo w ORDER BY w.WorldID;
```

## Or Use the SQL Script File

```bash
# From WSL terminal
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
mysql -u root -p < update_worlddbinfo_simple.sql
```

## Configuration Details

Based on your `gameserver.conf`:
- **Host:** 127.0.0.1 (localhost)
- **Database:** DARKEDEN
- **User:** elcastle
- **Password:** elca005
- **Port:** 3306

This will update WorldID entries: 0, 1, 2, 3

## Verify After Update

```sql
SELECT w.* FROM DARKEDEN.WorldDBInfo w ORDER BY w.WorldID;
```

All entries should show:
- Host: 127.0.0.1
- DB: DARKEDEN
- User: elcastle
- Password: elca005
- Port: 3306

