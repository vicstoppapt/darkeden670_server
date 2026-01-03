# DarkEden v670 - Network Architecture & Port Documentation

## 📡 Network Overview

The DarkEden server uses **host network mode** in Docker, meaning containers bind directly to the WSL host network interface. This allows direct access from Windows to WSL without port mapping.

## 🌐 Network Topology

```
Windows Host
    │
    ├── WSL2 (Ubuntu)
    │   │
    │   ├── IP: 172.22.45.117/20 (eth0)
    │   │
    │   └── Docker Containers (host network mode)
    │       │
    │       ├── LoginServer    → 127.0.0.1:9999 (TCP/UDP)
    │       ├── SharedServer   → 127.0.0.1:9977 (TCP)
    │       └── GameServer     → 127.0.0.1:9998 (TCP), 127.0.0.1:9997 (UDP)
    │
    └── MySQL Database → 127.0.0.1:3306 (on WSL host)
```

## 🔌 Port Configuration

### Login Server
- **TCP Port**: `9999`
- **UDP Port**: `9999`
- **Container**: `darkeden-loginserver`
- **Network Mode**: `host`
- **Access**: `127.0.0.1:9999` (from WSL) or `172.22.45.117:9999` (from Windows)

### Shared Server
- **TCP Port**: `9977`
- **Container**: `darkeden-sharedserver`
- **Network Mode**: `host`
- **Access**: `127.0.0.1:9977` (from WSL) or `172.22.45.117:9977` (from Windows)

### Game Server
- **TCP Port**: `9998` (main game connection)
- **UDP Port**: `9997` (game data)
- **PHP TCP Port**: `9931` (internal, not exposed)
- **Container**: `darkeden-gameserver`
- **Network Mode**: `host`
- **Access**: 
  - TCP: `127.0.0.1:9998` (from WSL) or `172.22.45.117:9998` (from Windows)
  - UDP: `127.0.0.1:9997` (from WSL) or `172.22.45.117:9997` (from Windows)

### Database (MySQL)
- **Port**: `3306`
- **Host**: `127.0.0.1` (on WSL host, not in Docker)
- **Access**: `127.0.0.1:3306` (from WSL) or `172.22.45.117:3306` (from Windows)

### Log Server (Internal)
- **LoginServer Log Port**: `5000`
- **SharedServer Log Port**: `5001`
- **Access**: Internal only (127.0.0.1)

## 🔗 Client Connection Information

### For Windows Client Testing

The client should connect to:
- **Login Server**: `172.22.45.117:9999` (TCP/UDP)
- **Game Server**: `172.22.45.117:9998` (TCP) and `172.22.45.117:9997` (UDP)

### WSL IP Address
Current WSL IP: **172.22.45.117** (may change on WSL restart)

To get current IP:
```bash
wsl hostname -I | awk '{print $1}'
```

Or from Windows PowerShell:
```powershell
wsl hostname -I
```

## 🧪 Port Testing

### From WSL (Inside)
```bash
# Test Login Server
nc -zv 127.0.0.1 9999

# Test Game Server TCP
nc -zv 127.0.0.1 9998

# Test Game Server UDP
nc -zv -u 127.0.0.1 9997

# Test Shared Server
nc -zv 127.0.0.1 9977
```

### From Windows (Outside WSL)
```powershell
# Test Login Server
Test-NetConnection -ComputerName 172.22.45.117 -Port 9999

# Test Game Server TCP
Test-NetConnection -ComputerName 172.22.45.117 -Port 9998

# Test Shared Server
Test-NetConnection -ComputerName 172.22.45.117 -Port 9977
```

### Using telnet (Windows)
```cmd
telnet 172.22.45.117 9999
telnet 172.22.45.117 9998
telnet 172.22.45.117 9977
```

## 🔧 Network Configuration Files

### docker-compose.yml
All services use `network_mode: host`, which means:
- No Docker port mapping needed
- Containers bind directly to host network
- Ports are accessible from WSL and Windows

### Server Configuration Files

#### Login Server (`loginserver/conf/loginserver.conf`)
```
LoginServerPort : 9999
LoginServerUDPPort : 9999
```

#### Shared Server (`sharedserver/conf/sharedserver.conf`)
```
TCPPort : 9977
```

#### Game Server (`gameserver/conf/gameserver.conf`)
```
TCPPort : 9998
GameServerUDPPort : 9997
LoginServerIP: 127.0.0.1
LoginServerUDPPort : 9999
SharedServerIP : 127.0.0.1
SharedServerPort : 9977
```

## 🚨 Firewall Considerations

### Windows Firewall
If ports are not accessible from Windows:
1. Open Windows Defender Firewall
2. Add inbound rules for ports: 9999, 9998, 9997, 9977
3. Allow both TCP and UDP for 9999 and 9997

### WSL Firewall
WSL typically doesn't have a firewall, but verify:
```bash
sudo ufw status
```

## 📊 Port Status Check

### Check Listening Ports (WSL)
```bash
ss -tuln | grep -E '9999|9998|9997|9977'
```

### Check from Container
```bash
docker compose exec gameserver ss -tuln
docker compose exec loginserver ss -tuln
docker compose exec sharedserver ss -tuln
```

## 🔄 Inter-Server Communication

Servers communicate using `127.0.0.1` (localhost) since they're all on the same host:
- GameServer → LoginServer: `127.0.0.1:9999`
- GameServer → SharedServer: `127.0.0.1:9977`
- All servers → MySQL: `127.0.0.1:3306`

## 📝 Client Configuration

### Client Server List Configuration
The client typically needs:
- **Server IP**: `172.22.45.117` (or current WSL IP)
- **Server Port**: `9999` (Login Server)
- **Game Port**: `9998` (Game Server TCP)
- **Game UDP Port**: `9997` (Game Server UDP)

### Finding WSL IP from Windows
```powershell
wsl hostname -I
```

Or check WSL network adapter in Windows:
```powershell
Get-NetAdapter | Where-Object {$_.InterfaceDescription -like "*WSL*"}
```

## 🛠️ Troubleshooting

### Port Not Accessible from Windows
1. Verify WSL IP: `wsl hostname -I`
2. Check if port is listening: `wsl ss -tuln | grep <port>`
3. Check Windows Firewall rules
4. Verify Docker containers are running: `docker compose ps`

### Port Not Accessible from WSL
1. Check container status: `docker compose ps`
2. Check container logs: `docker compose logs <service>`
3. Verify port in config files
4. Check if another process is using the port: `ss -tuln | grep <port>`

### Connection Refused
- Verify server is running: `docker compose ps`
- Check server logs: `docker compose logs <service>`
- Verify port configuration in `.conf` files
- Check if port is actually listening: `ss -tuln`

## 📚 Additional Resources

- Docker Compose file: `docker/docker-compose.yml`
- Server configs: `docker/*/conf/*.conf`
- Build scripts: `docker/build-*.sh`

