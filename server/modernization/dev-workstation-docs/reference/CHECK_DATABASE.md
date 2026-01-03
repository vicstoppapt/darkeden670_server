# Database Connection Diagnostic Steps

Please run these commands and share the results:

## Step 1: Check if MySQL/MariaDB is running
```bash
wsl bash -c "sudo service mysql status"
```
OR
```bash
wsl bash -c "systemctl status mysql"
```
OR
```bash
wsl bash -c "ps aux | grep mysql | grep -v grep"
```

## Step 2: Test database connection manually
```bash
wsl bash -c "mysql -h 127.0.0.1 -u elcastle -pelca005 DARKEDEN -e 'SELECT 1;' 2>&1"
```

## Step 3: Check config file formatting (look for extra newlines/spaces)
```bash
wsl bash -c "cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation && cat -A conf/loginserver.conf | grep -E 'DB_HOST|DB_USER|DB_PASSWORD|DB_DB|DB_PORT'"
```

## Step 4: Check what's currently running
```bash
wsl bash -c "ps aux | grep -E 'loginserver|sharedserver|gameserver' | grep -v grep"
```

## Step 5: Check sharedserver logs (since it seems to work)
```bash
wsl bash -c "tail -20 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/sharedserver.log"
```

## Step 6: Check loginserver logs (the failing one)
```bash
wsl bash -c "tail -30 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/loginserver.log"
```

## Step 7: Test if we can connect to MySQL on localhost
```bash
wsl bash -c "mysql -u elcastle -pelca005 -h localhost DARKEDEN -e 'SELECT VERSION();' 2>&1"
```

## Step 8: Check MySQL socket location (if localhost socket connection needed)
```bash
wsl bash -c "mysql -u elcastle -pelca005 -e 'SHOW VARIABLES LIKE \"socket\";' 2>&1"
```

