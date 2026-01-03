# Server Testing Guide

Complete guide for testing the DarkEden server locally and with clients.

---

## 🚀 Quick Start Testing

### **1. Prepare for Local Testing**

Update server configs to use localhost:

```bash
cd server/modernization
./scripts/deploy/prepare_local_testing.sh
```

This will:
- Backup current production configs
- Update all IP addresses from `192.168.0.19` to `127.0.0.1`
- Keep `HomePath` as `/home/darkeden/vs` (correct for production)

### **2. Start All Servers**

Start all servers together in one terminal:

```bash
cd server/prod-environment
./start
```

**How it works:**
- The `start` script runs all three servers in sequence
- Each server starts in the background (`&`)
- All servers run in the same terminal session
- Startup order: Shared Server → Login Server → Game Server

### **3. Configure Client**

Edit `Client/prod-environment/client-runtime/123.bat`:

```batch
fk NEWSTART Futec(127.0.0.1:9999)
```

### **4. Launch Client**

On Windows:
```cmd
cd Client\prod-environment\client-runtime
123.bat
```

Or directly:
```cmd
fk NEWSTART Futec(127.0.0.1:9999)
```

---

## ✅ Verification Steps

### **1. Check Servers Are Running**

```bash
ps aux | grep -E "gameserver|loginserver|sharedserver"
```

You should see all three processes running. They all run in the same terminal session when started with `./start`.

### **2. Check Ports Are Listening**

```bash
netstat -tuln | grep -E "9999|9998|9997|9977"
```

Expected output:
```
tcp  0  0  0.0.0.0:9977  LISTEN  (sharedserver)
tcp  0  0  0.0.0.0:9999  LISTEN  (loginserver)
tcp  0  0  0.0.0.0:9998  LISTEN  (gameserver)
udp  0  0  0.0.0.0:9997  (gameserver)
udp  0  0  0.0.0.0:9999  (loginserver)
```

### **3. Check Server Logs**

```bash
cd /home/darkeden/vs/bin
tail -f serverStart.log
tail -f ExceptionTrace.log
```

Look for:
- ✅ "GAME SERVER STARTED"
- ✅ No exception errors
- ✅ Zone initialization success messages

### **4. Test Client Connection**

1. Launch client
2. Should see login screen
3. Enter username/password
4. Should see server list
5. Should be able to select server and enter game

---

## 🔧 Configuration Summary

### **Server Configuration**

**For Local Testing:**
- All IPs: `127.0.0.1`
- HomePath: `/home/darkeden/vs` (production path, correct)
- Ports: 9977 (shared), 9999 (login), 9998 (game TCP), 9997 (game UDP)

**For Production:**
- IPs: Your server's IP (e.g., `192.168.0.19` or public IP)
- HomePath: `/home/darkeden/vs`
- Ports: Same as local testing

### **Client Configuration**

**For Local Testing:**
```batch
fk NEWSTART Futec(127.0.0.1:9999)
```

**For Production:**
```batch
fk NEWSTART Futec(YOUR_SERVER_IP:9999)
```

---

## 🐛 Common Issues

### **Issue: Client cannot connect**

**Solutions:**
1. Verify servers are running: `ps aux | grep server`
2. Check ports are listening: `netstat -tuln | grep 9999`
3. Check firewall: `sudo ufw status` (if using UFW)
4. Verify client IP in `123.bat` matches server IP

### **Issue: "Server not available" in client**

**Solutions:**
1. Check database is running: `systemctl status mysql`
2. Verify database connection in server configs
3. Check server logs for database errors
4. Verify `WorldInfo` and `GameServerGroupInfo` tables have data

### **Issue: Authentication fails**

**Solutions:**
1. Check user exists in database: `SELECT * FROM UserInfo WHERE UserID = 'username';`
2. Verify password is correct
3. Check server logs for authentication errors
4. Ensure database password encryption matches server expectations

### **Issue: Server crashes on startup**

**Solutions:**
1. Check `ExceptionTrace.log` for errors
2. Verify all data files exist in `data/` directory
3. Check database connection settings
4. Verify all required libraries are present in `lib/`

---

## 📊 Testing Checklist

### **Pre-Testing**
- [ ] Server binaries deployed
- [ ] Configuration files updated for testing
- [ ] Database is running and accessible
- [ ] All required data files present

### **Server Startup**
- [ ] Run `./start` script
- [ ] All three servers start in sequence (shared, login, game)
- [ ] No exceptions in logs
- [ ] All zones initialize successfully

### **Client Connection**
- [ ] Client launcher configured correctly
- [ ] Client can connect to login server
- [ ] Client shows server list
- [ ] Client can authenticate
- [ ] Client can enter game

### **In-Game Testing**
- [ ] Character can move
- [ ] NPCs are visible
- [ ] Items can be picked up
- [ ] Combat works
- [ ] Skills work
- [ ] No crashes during gameplay

---

## 🔄 Restoring Production Configuration

After testing, restore production configs:

```bash
cd server/prod-environment/darkeden/vs/conf

# Find the backup directory
ls -la backup_local_test_*

# Restore configs
cp backup_local_test_YYYYMMDD_HHMMSS/gameserver.conf ./gameserver.conf
cp backup_local_test_YYYYMMDD_HHMMSS/loginserver.conf ./loginserver.conf
cp backup_local_test_YYYYMMDD_HHMMSS/sharedserver.conf ./sharedserver.conf
```

Or manually update IPs back to production IPs.

---

## 📚 Additional Resources

- **Client Configuration:** See `CLIENT_CONFIGURATION.md`
- **External Access Guide:** See `EXTERNAL_ACCESS_GUIDE.md` (for testing from outside WSL)
- **Deployment Guide:** See `scripts/deploy/README.md`
- **Server Documentation:** See `modernization/dev-workstation-docs/MODERNIZATION_COMPLETE.md`

---

**Last Updated:** December 2024

