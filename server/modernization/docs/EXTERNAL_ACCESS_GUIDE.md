# External Access Guide - Testing Server from Outside WSL

Complete guide for configuring the DarkEden server to accept connections from outside WSL (Windows, other machines on your network, or the internet).

---

## 🌐 Overview

By default, the server binds to `127.0.0.1` (localhost), which only allows connections from within WSL. To allow external connections, you need to:

1. **Update server configs** to use the WSL IP address
2. **Ensure server binds to all interfaces** (0.0.0.0) or the WSL IP
3. **Configure Windows Firewall** to allow the ports
4. **Update client configuration** to connect to the WSL IP

---

## 📋 Step-by-Step Instructions

### **Step 1: Get Your WSL IP Address**

Run this in WSL:
```bash
ip addr show eth0 | grep "inet " | awk '{print $2}' | cut -d/ -f1
```

Or:
```bash
hostname -I | awk '{print $1}'
```

**Example output:** `172.22.45.117`

**Note:** WSL IP addresses can change when WSL restarts. For a stable IP, consider:
- Using the Windows host IP (if connecting from Windows)
- Setting up a static WSL IP
- Using `localhost` if connecting from Windows (Windows 11+ has automatic port forwarding)

---

### **Step 2: Update Server Configuration**

#### **Option A: Automatic Script (Recommended)**

```bash
cd DK670_Source/server/modernization/scripts/deploy
./prepare_external_access.sh
```

This script will:
- Detect your WSL IP address
- Update all server configs (gameserver.conf, loginserver.conf, sharedserver.conf)
- Create backups of original configs
- Keep database connections as `127.0.0.1` (since MySQL is in WSL)

#### **Option B: Manual Configuration**

Edit the following files in `prod-environment/darkeden/vs/conf/`:

**gameserver.conf:**
```
LoginServerIP: YOUR_WSL_IP        # Change from 127.0.0.1
LoginServerIP2: YOUR_WSL_IP        # Change from 127.0.0.1
SharedServerIP: YOUR_WSL_IP        # Change from 127.0.0.1
BillingServerIP: YOUR_WSL_IP      # Change from 127.0.0.1
LogServerIP: YOUR_WSL_IP          # Change from 127.0.0.1
# Keep DB_HOST as 127.0.0.1 (database is in WSL)
```

**loginserver.conf:**
```
BillingServerIP: YOUR_WSL_IP      # Change from 127.0.0.1
LogServerIP: YOUR_WSL_IP         # Change from 127.0.0.1
ChinaBillingServerIP: YOUR_WSL_IP # Change from 127.0.0.1
# Keep DB_HOST as 127.0.0.1 (database is in WSL)
```

**sharedserver.conf:**
```
LogServerIP: YOUR_WSL_IP          # Change from 127.0.0.1
# Keep DB_HOST as 127.0.0.1 (database is in WSL)
```

---

### **Step 3: Verify Server Binds to All Interfaces**

The server code needs to bind to `0.0.0.0` (all interfaces) or the WSL IP to accept external connections.

**Check if server is listening on all interfaces:**
```bash
netstat -tuln | grep -E "9999|9998|9997|9977"
```

**Expected output (good - listening on all interfaces):**
```
tcp  0  0  0.0.0.0:9977  LISTEN  (sharedserver)
tcp  0  0  0.0.0.0:9999  LISTEN  (loginserver)
tcp  0  0  0.0.0.0:9998  LISTEN  (gameserver)
udp  0  0  0.0.0.0:9997  (gameserver)
udp  0  0  0.0.0.0:9999  (loginserver)
```

**Bad output (only localhost - won't accept external connections):**
```
tcp  0  0  127.0.0.1:9977  LISTEN  (sharedserver)
tcp  0  0  127.0.0.1:9999  LISTEN  (loginserver)
```

**If the server only binds to 127.0.0.1:**
- You may need to modify the server source code to bind to `0.0.0.0` (INADDR_ANY)
- Or use port forwarding from Windows to WSL

---

### **Step 4: Configure Windows Firewall**

Allow the following ports through Windows Firewall:

**Ports to open:**
- **9999** (TCP/UDP) - Login Server
- **9998** (TCP) - Game Server TCP
- **9997** (UDP) - Game Server UDP
- **9977** (TCP) - Shared Server

#### **Using PowerShell (Run as Administrator):**

```powershell
# Allow TCP ports
New-NetFirewallRule -DisplayName "DarkEden Login Server" -Direction Inbound -LocalPort 9999 -Protocol TCP -Action Allow
New-NetFirewallRule -DisplayName "DarkEden Game Server TCP" -Direction Inbound -LocalPort 9998 -Protocol TCP -Action Allow
New-NetFirewallRule -DisplayName "DarkEden Shared Server" -Direction Inbound -LocalPort 9977 -Protocol TCP -Action Allow

# Allow UDP ports
New-NetFirewallRule -DisplayName "DarkEden Login Server UDP" -Direction Inbound -LocalPort 9999 -Protocol UDP -Action Allow
New-NetFirewallRule -DisplayName "DarkEden Game Server UDP" -Direction Inbound -LocalPort 9997 -Protocol UDP -Action Allow
```

#### **Using Windows Firewall GUI:**

1. Open "Windows Defender Firewall with Advanced Security"
2. Click "Inbound Rules" → "New Rule"
3. Select "Port" → "TCP" → Enter port (e.g., 9999)
4. Select "Allow the connection"
5. Apply to all profiles
6. Name it (e.g., "DarkEden Login Server")
7. Repeat for all ports (9999 TCP/UDP, 9998 TCP, 9997 UDP, 9977 TCP)

---

### **Step 5: Configure Client**

Update the client launcher to connect to your WSL IP:

**Edit `Client/prod-environment/client-runtime/123.bat`:**

```batch
fk NEWSTART Futec(YOUR_WSL_IP:9999)
```

**Example:**
```batch
fk NEWSTART Futec(172.22.45.117:9999)
```

**For testing from Windows:**
- If using Windows 11 with automatic port forwarding, you can use `localhost:9999` or `127.0.0.1:9999`
- Otherwise, use the WSL IP address

---

### **Step 6: Restart Servers**

After updating configs, restart the servers:

```bash
cd DK670_Source/server/prod-environment
./stop
./start
```

---

## 🔍 Verification

### **1. Check Servers Are Running**

```bash
ps aux | grep -E "gameserver|loginserver|sharedserver"
```

### **2. Check Ports Are Listening on All Interfaces**

```bash
netstat -tuln | grep -E "9999|9998|9997|9977"
```

Should show `0.0.0.0:PORT`, not `127.0.0.1:PORT`.

### **3. Test Connection from Windows**

From PowerShell on Windows:
```powershell
Test-NetConnection -ComputerName YOUR_WSL_IP -Port 9999
```

Should show `TcpTestSucceeded : True`.

### **4. Test from Another Machine**

From another machine on your network:
```bash
telnet YOUR_WSL_IP 9999
```

Or:
```bash
nc -zv YOUR_WSL_IP 9999
```

---

## 🐛 Troubleshooting

### **Issue: Client cannot connect from Windows**

**Solutions:**
1. **Check WSL IP hasn't changed:**
   ```bash
   ip addr show eth0 | grep "inet "
   ```
   WSL IPs can change on restart. Update configs if needed.

2. **Check Windows Firewall:**
   ```powershell
   Get-NetFirewallRule | Where-Object {$_.DisplayName -like "*DarkEden*"}
   ```

3. **Check if server is listening on all interfaces:**
   ```bash
   netstat -tuln | grep 9999
   ```
   Should show `0.0.0.0:9999`, not `127.0.0.1:9999`.

4. **Try using Windows host IP instead:**
   - Get Windows IP: `ipconfig` in PowerShell
   - Use that IP in client config
   - Windows 11+ automatically forwards ports from Windows to WSL

### **Issue: Server only binds to 127.0.0.1**

**Solution:** The server code may be hardcoded to bind to localhost. You have two options:

1. **Modify server source code** to bind to `0.0.0.0` (INADDR_ANY)
2. **Use Windows port forwarding** (Windows 11+ does this automatically)

### **Issue: Connection works from Windows but not from other machines**

**Solutions:**
1. Check Windows Firewall allows connections from your network
2. Check router firewall (if testing from outside your network)
3. Verify you're using the correct IP (WSL IP for same network, public IP for internet)
4. Check if your router has port forwarding configured (for internet access)

### **Issue: WSL IP changes on restart**

**Solutions:**
1. **Use Windows host IP instead** (more stable)
2. **Set static WSL IP** (advanced, requires WSL config)
3. **Use localhost** if connecting from Windows (Windows 11+ automatic port forwarding)

---

## 📝 Configuration Summary

### **For Testing from Windows (Same Machine)**

**Option 1: Use WSL IP**
- Server configs: Use WSL IP (e.g., `172.22.45.117`)
- Client config: Use WSL IP (e.g., `172.22.45.117:9999`)

**Option 2: Use localhost (Windows 11+)**
- Server configs: Use `127.0.0.1` (default)
- Client config: Use `127.0.0.1:9999` or `localhost:9999`
- Windows 11+ automatically forwards ports from Windows to WSL

### **For Testing from Other Machines on Network**

- Server configs: Use WSL IP (e.g., `172.22.45.117`)
- Client config: Use WSL IP (e.g., `172.22.45.117:9999`)
- Ensure Windows Firewall allows connections

### **For Internet Access**

- Server configs: Use WSL IP or public IP
- Client config: Use your public IP or domain name
- Configure router port forwarding
- Configure Windows Firewall
- Consider security implications (expose only necessary ports)

---

## 🔄 Restoring Localhost Configuration

To restore configs for localhost-only access:

```bash
cd DK670_Source/server/prod-environment/darkeden/vs/conf

# Find backup directory
ls -la backup_external_access_*

# Restore configs
cp backup_external_access_YYYYMMDD_HHMMSS/gameserver.conf ./gameserver.conf
cp backup_external_access_YYYYMMDD_HHMMSS/loginserver.conf ./loginserver.conf
cp backup_external_access_YYYYMMDD_HHMMSS/sharedserver.conf ./sharedserver.conf
```

Or use the `prepare_local_testing.sh` script:
```bash
cd DK670_Source/server/modernization/scripts/deploy
./prepare_local_testing.sh
```

---

## 📚 Additional Notes

### **WSL Network Architecture**

- WSL has its own virtual network interface
- WSL IP is typically in the `172.x.x.x` range
- Windows can access WSL via the WSL IP
- WSL can access Windows via the Windows host IP (usually `172.x.x.1`)

### **Port Forwarding (Windows 11+)**

Windows 11 and Windows Server 2022 automatically forward ports from Windows to WSL:
- Connections to `localhost:PORT` on Windows are forwarded to WSL
- No manual configuration needed
- Works for both TCP and UDP

### **Security Considerations**

When exposing the server to external access:
- Ensure strong database passwords
- Consider using a VPN for remote access
- Monitor server logs for suspicious activity
- Keep server software updated
- Use firewall rules to restrict access if possible

---

## 🧪 Quick Test Checklist

- [ ] WSL IP address identified
- [ ] Server configs updated with WSL IP
- [ ] Servers restarted
- [ ] Ports listening on `0.0.0.0` (all interfaces)
- [ ] Windows Firewall configured
- [ ] Client configured with WSL IP
- [ ] Connection test successful from Windows
- [ ] Connection test successful from other machine (if applicable)

---

**Last Updated:** December 2024

