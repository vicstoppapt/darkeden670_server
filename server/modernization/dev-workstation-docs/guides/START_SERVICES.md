# Starting DarkEden Servers as Systemd Services

## Quick Start Commands

### 1. Copy Service Files (one-time setup)
```bash
sudo cp /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/darked-loginserver.service /etc/systemd/system/
sudo cp /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/darked-sharedserver.service /etc/systemd/system/
sudo systemctl daemon-reload
```

### 2. Fix Service Files (User field needs to be your username)
Edit the service files and replace `%i` with your username (`vicstoppa`):

```bash
sudo sed -i 's/User=%i/User=vicstoppa/g' /etc/systemd/system/darked-loginserver.service
sudo sed -i 's/User=%i/User=vicstoppa/g' /etc/systemd/system/darked-sharedserver.service
sudo systemctl daemon-reload
```

### 3. Start Services
```bash
sudo systemctl start darked-loginserver.service
sudo systemctl start darked-sharedserver.service
```

### 4. Enable Auto-Start (Optional)
```bash
sudo systemctl enable darked-loginserver.service
sudo systemctl enable darked-sharedserver.service
```

## How to Check Status

### Check if services are running:
```bash
sudo systemctl status darked-loginserver.service
sudo systemctl status darked-sharedserver.service
```

### Check if processes are running:
```bash
ps aux | grep -E 'loginserver|sharedserver' | grep -v grep
```

### Check if ports are listening:
```bash
ss -tuln | grep -E ':9999|:9977'
# or
netstat -tuln | grep -E ':9999|:9977'
```

### View logs:
```bash
# Live log viewing
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/loginserver.log
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/sharedserver.log

# Last 50 lines
tail -50 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/loginserver.log
tail -50 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/sharedserver.log
```

### Check for errors:
```bash
grep -i 'error\|exception\|crash' /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/*.log
```

## Stop Services

```bash
sudo systemctl stop darked-sharedserver.service
sudo systemctl stop darked-loginserver.service
```

## Restart Services

```bash
sudo systemctl restart darked-loginserver.service
sudo systemctl restart darked-sharedserver.service
```

## Disable Auto-Start

```bash
sudo systemctl disable darked-loginserver.service
sudo systemctl disable darked-sharedserver.service
```

## Quick Status Check Script

```bash
#!/bin/bash
echo "=== DarkEden Server Status ==="
echo ""
echo "Login Server:"
sudo systemctl is-active darked-loginserver.service
echo ""
echo "Shared Server:"
sudo systemctl is-active darked-sharedserver.service
echo ""
echo "Running Processes:"
ps aux | grep -E 'loginserver|sharedserver' | grep -v grep
echo ""
echo "Ports:"
ss -tuln | grep -E ':9999|:9977'
```

## Notes

- Services will auto-restart on failure (Restart=on-failure)
- Logs are written to: `/mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/`
- Shared server requires login server to be running first (Requires=darked-loginserver.service)

