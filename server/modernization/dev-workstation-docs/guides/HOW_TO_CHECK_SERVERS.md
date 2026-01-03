# How to Check if DarkEden Servers Are Running

## Quick Status Check

Run this command to check everything at once:
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./check_server_status.sh
```

## Manual Checks

### 1. Check if Processes are Running
```bash
ps aux | grep -E 'loginserver|sharedserver|gameserver' | grep -v grep
```

**Expected Output:**
```
vicstop+    7309  6.3  0.3 132068 45920 ?  Ssl  23:20  2:18 .../loginserver ...
vicstop+    7322  5.3  0.3 421180 39840 ?  Ssl  23:20  1:57 .../sharedserver ...
```

**What to look for:**
- ✅ If you see processes with `loginserver`, `sharedserver`, or `gameserver` → Server is running
- ❌ If no processes found → Server is NOT running

---

### 2. Check if Ports are Listening
```bash
ss -tuln | grep -E ':9999|:9977|:9998'
```

**Expected Output:**
```
tcp   LISTEN  0  5  0.0.0.0:9999  0.0.0.0:*  # Login Server
tcp   LISTEN  0  5  0.0.0.0:9977  0.0.0.0:*  # Shared Server
tcp   LISTEN  0  5  0.0.0.0:9998  0.0.0.0:*  # Game Server (TCP)
udp   UNCONN  0  0  0.0.0.0:9999  0.0.0.0:*  # Login Server (UDP)
udp   UNCONN  0  0  0.0.0.0:9997  0.0.0.0:*  # Game Server (UDP)
```

**What to look for:**
- ✅ If ports show `LISTEN` or `UNCONN` → Server is accepting connections
- ❌ If ports are missing → Server is NOT running or failed to start

---

### 3. Check Service Status (if running as services)
```bash
echo '123456' | sudo -S systemctl status darked-loginserver.service --no-pager
echo '123456' | sudo -S systemctl status darked-sharedserver.service --no-pager
```

**Expected Output:**
```
● darked-loginserver.service - DarkEden v670 Login Server
     Loaded: loaded (/etc/systemd/system/darked-loginserver.service; ...)
     Active: active (running) since ...
```

**What to look for:**
- ✅ `Active: active (running)` → Service is running
- ❌ `Active: inactive (dead)` → Service is NOT running
- ❌ `Active: failed` → Service crashed or failed to start

---

### 4. Check Logs for Errors
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation

# Check Login Server for errors
tail -50 log/loginserver.log | grep -i 'error\|exception\|crash\|fail'

# Check Shared Server for errors
tail -50 log/sharedserver.log | grep -i 'error\|exception\|crash\|fail'

# Check Game Server for errors (if running)
tail -50 log/gameserver.log | grep -i 'error\|exception\|crash\|fail'
```

**What to look for:**
- ✅ No output or only old errors → Server running normally
- ❌ Recent errors/exceptions → Investigate the issue

---

### 5. Check Last Log Messages (Success Indicators)

**Login Server:**
```bash
tail -5 log/loginserver.log
```
**Expected final message:**
```
Adding TID connection END
```

**Shared Server:**
```bash
tail -5 log/sharedserver.log
```
**Expected final message:**
```
---------- Start SharedServer ---------
```

**Game Server:**
```bash
tail -5 log/gameserver.log
```
**Expected final messages:**
```
>>> ALL INITIALIZATIONS ARE COMPLETED SUCCESSFULLY.
>>> STARTING ClientManager->start() INFINITE LOOP...
>>> GAME SERVER STARTED - Runtime mode (errors/warnings only)
```

---

## Complete Status Check Script

Save this as `check_servers_quick.sh`:

```bash
#!/bin/bash
echo "=========================================="
echo "DARKEDEN SERVER STATUS CHECK"
echo "=========================================="
echo ""

# Check processes
echo "1. PROCESS CHECK:"
if ps aux | grep -E './loginserver.*-f' | grep -v grep > /dev/null; then
    PID=$(ps aux | grep -E './loginserver.*-f' | grep -v grep | awk '{print $2}' | head -1)
    echo "  ✓ Login Server RUNNING (PID: $PID)"
else
    echo "  ✗ Login Server NOT RUNNING"
fi

if ps aux | grep -E './sharedserver.*-f' | grep -v grep > /dev/null; then
    PID=$(ps aux | grep -E './sharedserver.*-f' | grep -v grep | awk '{print $2}' | head -1)
    echo "  ✓ Shared Server RUNNING (PID: $PID)"
else
    echo "  ✗ Shared Server NOT RUNNING"
fi

if ps aux | grep -E './gameserver.*-f' | grep -v grep > /dev/null; then
    PID=$(ps aux | grep -E './gameserver.*-f' | grep -v grep | awk '{print $2}' | head -1)
    echo "  ✓ Game Server RUNNING (PID: $PID)"
else
    echo "  ✗ Game Server NOT RUNNING"
fi

echo ""

# Check ports
echo "2. PORT CHECK:"
if ss -tuln | grep -q ':9999'; then
    echo "  ✓ Port 9999 (Login Server) LISTENING"
else
    echo "  ✗ Port 9999 (Login Server) NOT LISTENING"
fi

if ss -tuln | grep -q ':9977'; then
    echo "  ✓ Port 9977 (Shared Server) LISTENING"
else
    echo "  ✗ Port 9977 (Shared Server) NOT LISTENING"
fi

if ss -tuln | grep -q ':9998'; then
    echo "  ✓ Port 9998 (Game Server TCP) LISTENING"
else
    echo "  ✗ Port 9998 (Game Server TCP) NOT LISTENING"
fi

echo ""

# Check for recent errors
echo "3. ERROR CHECK (last 50 lines):"
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation 2>/dev/null || exit

ERRORS=$(tail -50 log/loginserver.log 2>/dev/null | grep -i 'error\|exception' | wc -l)
if [ "$ERRORS" -eq 0 ]; then
    echo "  ✓ Login Server: No recent errors"
else
    echo "  ⚠ Login Server: $ERRORS recent error(s) found"
fi

ERRORS=$(tail -50 log/sharedserver.log 2>/dev/null | grep -i 'error\|exception' | wc -l)
if [ "$ERRORS" -eq 0 ]; then
    echo "  ✓ Shared Server: No recent errors"
else
    echo "  ⚠ Shared Server: $ERRORS recent error(s) found"
fi

ERRORS=$(tail -50 log/gameserver.log 2>/dev/null | grep -i 'error\|exception' | wc -l)
if [ "$ERRORS" -eq 0 ]; then
    echo "  ✓ Game Server: No recent errors"
else
    echo "  ⚠ Game Server: $ERRORS recent error(s) found"
fi

echo ""
echo "=========================================="
```

Make it executable:
```bash
chmod +x check_servers_quick.sh
```

Run it:
```bash
./check_servers_quick.sh
```

---

## Quick Reference

| Check | Command | Expected Result |
|-------|---------|-----------------|
| **Process running?** | `ps aux \| grep loginserver \| grep -v grep` | Shows process with PID |
| **Port listening?** | `ss -tuln \| grep :9999` | Shows port in LISTEN state |
| **Service active?** | `echo '123456' \| sudo -S systemctl is-active darked-loginserver.service` | Returns `active` |
| **Recent errors?** | `tail -50 log/loginserver.log \| grep -i error` | No output (or old errors only) |
| **Success message?** | `tail -3 log/loginserver.log` | Shows "Adding TID connection END" |

---

## Troubleshooting

### Server not running?
1. Check logs: `tail -50 log/loginserver.log`
2. Check for errors: `grep -i error log/loginserver.log | tail -10`
3. Try starting manually: `cd bin && ./loginserver -f ../conf/loginserver.conf`

### Port not listening?
- Server might have crashed
- Check logs for connection errors
- Verify MySQL is running: `echo '123456' | sudo -S systemctl status mysql`

### Errors in logs?
- Check MySQL connection: Ensure MySQL is running
- Check configuration files: Verify `.conf` files are correct
- Check permissions: Ensure log directory is writable

