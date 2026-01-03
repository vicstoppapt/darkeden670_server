# Client Configuration Guide

Guide for configuring the DarkEden client to connect to your server.

---

## 📋 Client Structure

The client runtime is located at:
```
Client/prod-environment/client-runtime/
├── fk.exe                    # Main client executable
├── 123.bat                   # Client launcher script
├── interface.ini             # UI layout configuration
├── data/
│   └── darkedeneng.ini      # Client data/strings
└── [other DLLs and data files]
```

---

## 🔧 Client Configuration

### **1. Client Launcher (`123.bat`)**

The client launcher script contains the server connection information:

**Current format:**
```batch
fk NEWSTART Futec(192.168.0.19:9999)
```

**Format breakdown:**
- `fk` - Client executable name
- `NEWSTART` - Launch mode/parameter
- `Futec(IP:PORT)` - Server connection info
  - `IP` - Login server IP address
  - `PORT` - Login server port (usually 9999)

**For local testing, update to:**
```batch
fk NEWSTART Futec(127.0.0.1:9999)
```

**For production, use your server's IP:**
```batch
fk NEWSTART Futec(YOUR_SERVER_IP:9999)
```

---

## 🌐 Server Ports

The client connects to these server ports:

| Server | Port | Protocol | Purpose |
|--------|------|----------|---------|
| **Login Server** | 9999 | TCP/UDP | Authentication, server list |
| **Game Server** | 9998 | TCP | Main game connection |
| **Game Server UDP** | 9997 | UDP | Game data updates |

**Note:** The client first connects to the Login Server (port 9999), which then provides the Game Server connection information.

---

## 📝 Configuration Steps

### **Step 1: Update Client Launcher**

Edit `Client/prod-environment/client-runtime/123.bat`:

**For local testing:**
```batch
fk NEWSTART Futec(127.0.0.1:9999)
```

**For production:**
```batch
fk NEWSTART Futec(YOUR_PRODUCTION_IP:9999)
```

### **Step 2: Verify Server Configuration**

Ensure your server configs match:

**Login Server (`loginserver.conf`):**
```
LoginServerPort : 9999
LoginServerUDPPort : 9999
```

**Game Server (`gameserver.conf`):**
```
TCPPort : 9998
GameServerUDPPort : 9997
LoginServerIP: 127.0.0.1  (or your server IP)
LoginServerUDPPort : 9999
```

### **Step 3: Start Servers**

Start servers in order:
1. **Shared Server** (port 9977)
2. **Login Server** (port 9999)
3. **Game Server** (port 9998)

### **Step 4: Launch Client**

Run the client launcher:
```batch
cd Client/prod-environment/client-runtime
123.bat
```

Or directly:
```batch
fk NEWSTART Futec(127.0.0.1:9999)
```

---

## 🔍 Troubleshooting

### **Client cannot connect to server**

1. **Check server is running:**
   ```bash
   ps aux | grep -E "gameserver|loginserver|sharedserver"
   ```

2. **Check ports are listening:**
   ```bash
   netstat -tuln | grep -E "9999|9998|9997|9977"
   ```

3. **Check firewall:**
   - Ensure ports 9999, 9998, 9997, 9977 are open
   - For local testing, firewall should allow localhost connections

4. **Verify IP address:**
   - For local testing: Use `127.0.0.1`
   - For network testing: Use your machine's IP (e.g., `192.168.1.100`)
   - For production: Use your server's public IP

### **Client connects but shows "Server not available"**

1. **Check database connection:**
   - Verify MySQL is running
   - Check database credentials in server configs
   - Ensure database is initialized

2. **Check server logs:**
   ```bash
   tail -f /home/darkeden/vs/bin/serverStart.log
   tail -f /home/darkeden/vs/bin/ExceptionTrace.log
   ```

3. **Verify WorldInfo/ServerInfo in database:**
   - Check `WorldInfo` table has entries
   - Check `GameServerGroupInfo` table has entries

### **Client shows login screen but cannot authenticate**

1. **Check user account exists:**
   ```sql
   SELECT * FROM UserInfo WHERE UserID = 'your_username';
   ```

2. **Check password:**
   - Verify password is correctly hashed in database
   - Check password encryption method matches server

3. **Check server logs for authentication errors**

---

## 🧪 Testing Checklist

- [ ] Server configs updated for local testing (if needed)
- [ ] Client launcher (`123.bat`) updated with correct IP
- [ ] All three servers started (shared, login, game)
- [ ] Ports are listening (9999, 9998, 9997, 9977)
- [ ] Database is running and accessible
- [ ] Firewall allows connections
- [ ] Client can connect to login server
- [ ] Client can see server list
- [ ] Client can authenticate
- [ ] Client can enter game

---

## 📚 Additional Notes

### **Client Version Compatibility**

The client must match the server version. Ensure:
- Client protocol version matches server
- Client data files match server expectations
- Client executable is compatible with server

### **Network Configuration**

**For local testing:**
- Use `127.0.0.1` for all connections
- No firewall configuration needed (localhost)

**For network testing:**
- Use your machine's local IP (e.g., `192.168.1.100`)
- Ensure firewall allows connections on required ports
- Ensure router allows connections (if testing from different network)

**For production:**
- Use your server's public IP or domain name
- Configure firewall to allow connections
- Consider using a domain name instead of IP for easier management

---

**Last Updated:** December 2024

