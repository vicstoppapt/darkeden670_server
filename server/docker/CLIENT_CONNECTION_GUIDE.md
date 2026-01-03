# DarkEden v670 - Client Connection Guide

## 🎮 Quick Start for Client Testing

### Current Server Information

**WSL IP Address**: `172.22.45.117`  
**Note**: This IP may change when WSL restarts. Use the commands below to get the current IP.

### Client Server Configuration

Configure your client to connect to:

| Server | IP Address | Port | Protocol |
|--------|-----------|------|----------|
| Login Server | `172.22.45.117` | `9999` | TCP/UDP |
| Game Server | `172.22.45.117` | `9998` | TCP |
| Game Server | `172.22.45.117` | `9997` | UDP |
| Shared Server | `172.22.45.117` | `9977` | TCP |

## 🔍 Getting Current WSL IP

### From Windows PowerShell
```powershell
wsl hostname -I
```

### From Windows CMD
```cmd
wsl hostname -I
```

### From WSL
```bash
hostname -I | awk '{print $1}'
```

## ✅ Port Status Verification

### All Ports Are Currently Active ✅

**Test Results (Latest)**:
- ✅ Login Server TCP (9999): **OPEN**
- ✅ Login Server UDP (9999): **LISTENING**
- ✅ Game Server TCP (9998): **OPEN**
- ✅ Game Server UDP (9997): **LISTENING**
- ✅ Shared Server TCP (9977): **OPEN**

### Test Ports from Windows

Run the PowerShell test script:
```powershell
cd C:\games\DarkEdenv670\server\docker
.\test-ports.ps1
```

Or test manually:
```powershell
Test-NetConnection -ComputerName 172.22.45.117 -Port 9999
Test-NetConnection -ComputerName 172.22.45.117 -Port 9998
Test-NetConnection -ComputerName 172.22.45.117 -Port 9977
```

### Test Ports from WSL

Run the bash test script:
```bash
cd /mnt/c/games/DarkEdenv670/server/docker
./test-ports.sh
```

Or test manually:
```bash
nc -zv 127.0.0.1 9999
nc -zv 127.0.0.1 9998
nc -zv -u 127.0.0.1 9997
nc -zv 127.0.0.1 9977
```

## 🔧 Client Configuration

### Typical Client Server List Format

Most DarkEden clients use a server list file (e.g., `serverlist.txt` or similar) with format:

```
ServerName|172.22.45.117|9999|9998|9997
```

Or in client configuration:
- **Server IP**: `172.22.45.117`
- **Login Port**: `9999`
- **Game TCP Port**: `9998`
- **Game UDP Port**: `9997`

## 🚨 Troubleshooting

### Client Cannot Connect

1. **Check WSL IP Address**
   ```powershell
   wsl hostname -I
   ```
   Update client config if IP changed.

2. **Verify Ports Are Open**
   ```powershell
   .\test-ports.ps1
   ```

3. **Check Windows Firewall**
   - Open Windows Defender Firewall
   - Ensure ports 9999, 9998, 9997, 9977 are allowed
   - Allow both TCP and UDP for 9999 and 9997

4. **Verify Servers Are Running**
   ```bash
   wsl docker compose ps
   ```
   All services should show "Up" status.

5. **Check Server Logs**
   ```bash
   wsl docker compose logs gameserver --tail 50
   wsl docker compose logs loginserver --tail 50
   ```

### Port Shows as Closed

1. **Restart Docker Containers**
   ```bash
   wsl docker compose restart
   ```

2. **Check if Port is Actually Listening**
   ```bash
   wsl ss -tuln | grep -E '9999|9998|9997|9977'
   ```

3. **Check Windows Firewall Rules**
   - Windows Defender Firewall → Advanced Settings
   - Inbound Rules → Check if ports are blocked

### Connection Timeout

1. **Verify WSL Network**
   ```powershell
   wsl ip addr show eth0
   ```

2. **Ping WSL from Windows**
   ```powershell
   ping 172.22.45.117
   ```

3. **Check WSL2 Network Adapter**
   ```powershell
   Get-NetAdapter | Where-Object {$_.InterfaceDescription -like "*WSL*"}
   ```

## 📋 Network Architecture Summary

```
Windows Host
    │
    └── WSL2 (172.22.45.117)
        │
        └── Docker (host network mode)
            │
            ├── LoginServer  → 0.0.0.0:9999 (TCP/UDP)
            ├── GameServer   → 0.0.0.0:9998 (TCP), 0.0.0.0:9997 (UDP)
            └── SharedServer → 0.0.0.0:9977 (TCP)
```

**Key Points**:
- All containers use `network_mode: host`
- Ports bind to `0.0.0.0` (all interfaces)
- Accessible from Windows via WSL IP
- No Docker port mapping needed

## 📚 Additional Documentation

- **Network Architecture**: See `NETWORK_ARCHITECTURE.md`
- **Docker Setup**: See `README.md`
- **Build Instructions**: See `QUICK_START.md`

## 🔄 Updating Client After WSL Restart

If WSL IP changes after restart:

1. Get new IP:
   ```powershell
   wsl hostname -I
   ```

2. Update client configuration with new IP

3. Test connectivity:
   ```powershell
   .\test-ports.ps1
   ```

## ✅ Current Status (Verified)

- ✅ All servers running
- ✅ All ports listening
- ✅ Ports accessible from Windows
- ✅ Network connectivity confirmed
- ✅ Ready for client testing

**Last Verified**: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")

