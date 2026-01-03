# How to Check Server Status - Quick Reference

## ✅ Services are now running!

Use these commands to check status:

### 1. Check Service Status
```bash
# Login Server
sudo systemctl status darked-loginserver.service

# Shared Server  
sudo systemctl status darked-sharedserver.service

# Both at once
sudo systemctl status darked-loginserver.service darked-sharedserver.service
```

### 2. Check if Processes are Running
```bash
ps aux | grep -E 'loginserver|sharedserver' | grep -v grep
```

### 3. Check if Ports are Listening
```bash
ss -tuln | grep -E ':9999|:9977'
# or
netstat -tuln | grep -E ':9999|:9977'
```

### 4. View Logs
```bash
# Live log viewing (Ctrl+C to exit)
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/loginserver.log
tail -f /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/sharedserver.log

# Last 50 lines
tail -50 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/loginserver.log
tail -50 /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/sharedserver.log
```

### 5. Check for Errors
```bash
grep -i 'error\|exception\|crash' /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/log/*.log
```

### 6. Stop Services
```bash
sudo systemctl stop darked-sharedserver.service
sudo systemctl stop darked-loginserver.service
```

### 7. Restart Services
```bash
sudo systemctl restart darked-loginserver.service
sudo systemctl restart darked-sharedserver.service
```

### 8. Enable Auto-Start on Boot
```bash
sudo systemctl enable darked-loginserver.service
sudo systemctl enable darked-sharedserver.service
```

### 9. Disable Auto-Start
```bash
sudo systemctl disable darked-loginserver.service
sudo systemctl disable darked-sharedserver.service
```

## Quick Status Script

Save this as `check_services.sh`:

```bash
#!/bin/bash
echo "=== DarkEden Server Status ==="
echo ""
echo "Login Server Status:"
sudo systemctl is-active darked-loginserver.service
echo ""
echo "Shared Server Status:"
sudo systemctl is-active darked-sharedserver.service
echo ""
echo "Running Processes:"
ps aux | grep -E 'loginserver|sharedserver' | grep -v grep
echo ""
echo "Ports Listening:"
ss -tuln | grep -E ':9999|:9977' || echo "No ports found"
```

## Expected Results

**If services are running correctly:**
- `systemctl status` shows: `Active: active (running)`
- `ps aux` shows the processes running
- Ports 9999 and 9977 are listening
- Logs show startup messages without errors

