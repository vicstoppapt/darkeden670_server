# DarkEden Server Service Management Guide

## Prerequisites

Before using systemd services, ensure:
1. MySQL/MariaDB is running and accessible
2. Database credentials in config files are correct
3. You have permission to install systemd services (sudo)

## Installing Services

### Step 1: Copy service files to systemd directory

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
sudo cp darked-loginserver.service /etc/systemd/system/
sudo cp darked-sharedserver.service /etc/systemd/system/
sudo systemctl daemon-reload
```

### Step 2: Enable services to start on boot (optional)

```bash
sudo systemctl enable darked-loginserver.service
sudo systemctl enable darked-sharedserver.service
```

## Starting Services

**IMPORTANT: Start servers in this exact order!**

### Start Login Server (FIRST)
```bash
sudo systemctl start darked-loginserver.service
```

### Check Login Server Status
```bash
sudo systemctl status darked-loginserver.service
```

### Wait for Login Server to be ready (5-10 seconds), then start Shared Server
```bash
sudo systemctl start darked-sharedserver.service
```

### Check Shared Server Status
```bash
sudo systemctl status darked-sharedserver.service
```

## Stopping Services

**IMPORTANT: Stop servers in reverse order!**

### Stop Shared Server (FIRST)
```bash
sudo systemctl stop darked-sharedserver.service
```

### Stop Login Server
```bash
sudo systemctl stop darked-loginserver.service
```

## Viewing Logs

### View Login Server Logs
```bash
# Real-time
sudo journalctl -u darked-loginserver.service -f

# Or view log file directly
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/loginserver.log
```

### View Shared Server Logs
```bash
# Real-time
sudo journalctl -u darked-sharedserver.service -f

# Or view log file directly
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/sharedserver.log
```

## Alternative: Manual Start (Without systemd)

If you prefer not to use systemd, you can use the provided startup scripts:

### Start Login Server
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./start_loginserver.sh
```

### Start Shared Server (after loginserver is running)
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./start_sharedserver.sh
```

### Stop Servers Manually
```bash
pkill -f loginserver
pkill -f sharedserver
```

## Checking Server Status

### Check if servers are running
```bash
ps aux | grep -E 'loginserver|sharedserver' | grep -v grep
```

### Check if ports are listening
```bash
# Login Server (port 9999)
netstat -tuln | grep 9999

# Shared Server (port 9977)
netstat -tuln | grep 9977
```

## Troubleshooting

### Service fails to start
1. Check logs: `sudo journalctl -u darked-loginserver.service -n 50`
2. Verify config file exists and is readable
3. Check database connectivity
4. Verify binary has execute permissions

### Port already in use
```bash
# Find process using port
sudo lsof -i :9999  # for loginserver
sudo lsof -i :9977  # for sharedserver

# Kill process if needed
sudo kill -9 <PID>
```

### Database connection errors
1. Verify MySQL is running: `sudo systemctl status mysql`
2. Check database credentials in config files
3. Test connection: `mysql -h 127.0.0.1 -u elcastle -p DARKEDEN`

## After Services Are Running

Once both login and shared servers are running successfully, you can start the gameserver:

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./start_gameserver.sh
```

Or manually:
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./gameserver -f ../conf/gameserver.conf
```

