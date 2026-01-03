# Server Status Check Commands

## Quick Status Check (All Servers)

Run this script to check all servers:
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./check_server_status.sh
```

## Individual Status Checks

### Check Login Server
```bash
# Check if running
pgrep -f "loginserver.*-f" && echo "✓ Running" || echo "✗ Not running"

# Check PID and details
ps aux | grep loginserver | grep -v grep

# Check port 9999
netstat -tuln | grep 9999 || ss -tuln | grep 9999

# View latest log
tail -20 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/loginserver.log
```

### Check Shared Server
```bash
# Check if running
pgrep -f "sharedserver.*-f" && echo "✓ Running" || echo "✗ Not running"

# Check PID and details
ps aux | grep sharedserver | grep -v grep

# Check port 9977
netstat -tuln | grep 9977 || ss -tuln | grep 9977

# View latest log
tail -20 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/sharedserver.log
```

### Check Game Server
```bash
# Check if running
pgrep -f "gameserver.*-f" && echo "✓ Running" || echo "✗ Not running"

# Check PID and details
ps aux | grep gameserver | grep -v grep

# View latest log
tail -20 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/gameserver.log
```

## One-Liner Status Checks

```bash
# All servers at once
echo "Login:" $(pgrep -f "loginserver.*-f" && echo "✓" || echo "✗") "| Shared:" $(pgrep -f "sharedserver.*-f" && echo "✓" || echo "✗") "| Game:" $(pgrep -f "gameserver.*-f" && echo "✓" || echo "✗")

# Just check if ports are listening
echo "Port 9999 (Login):" $(netstat -tuln 2>/dev/null | grep -q ":9999" && echo "✓" || echo "✗") "| Port 9977 (Shared):" $(netstat -tuln 2>/dev/null | grep -q ":9977" && echo "✓" || echo "✗")
```

## Watch Logs in Real-Time

```bash
# Login Server
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/loginserver.log

# Shared Server
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/sharedserver.log

# Game Server
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/gameserver.log

# All servers at once (in separate terminals)
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/*.log
```

