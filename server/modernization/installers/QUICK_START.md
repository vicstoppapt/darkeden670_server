# DarkEden v670 - Quick Start Guide

## 🚀 Quick Setup (TL;DR)

### 1. Install Dependencies (Ubuntu/Debian)

```bash
sudo apt-get update
sudo apt-get install -y build-essential g++ make libmysqlclient-dev mysql-server
sudo apt-get install -y lua5.1 liblua5.1-dev libxerces-c-dev zlib1g-dev
```

### 2. Setup MySQL

```bash
sudo mysql -e "CREATE DATABASE DARKEDEN;"
sudo mysql -e "CREATE USER 'elcastle'@'localhost' IDENTIFIED BY 'elca005';"
sudo mysql -e "GRANT ALL ON DARKEDEN.* TO 'elcastle'@'localhost';"
```

### 3. Build Server

```bash
cd dev-workstation/src
# Edit Makefiles to update paths if needed
make all
```

### 4. Configure & Run

```bash
# Copy production files
sudo cp -r prod-environment/darkeden /home/

# Edit configuration files
nano /home/darkeden/vs/conf/gameserver.conf
nano /home/darkeden/vs/conf/loginserver.conf

# Start servers
cd /home/darkeden/vs/bin
./loginserver &
./sharedserver &
./gameserver &
```

## 📁 Directory Structure

```
server/
├── dev-workstation/      # Development files
│   ├── src/             # Source code
│   ├── soft/            # GCC 4.1.1 (reference)
│   ├── lua-5.1.3/      # Lua source
│   └── xerces-c/        # Xerces source
│
├── prod-environment/    # Production files
│   ├── darkeden/vs/    # Server binaries & data
│   ├── start           # Start script
│   └── stop            # Stop script
│
└── README.md           # Full documentation
```

## 🔑 Key Information

- **Database**: DARKEDEN
- **User**: elcastle
- **Password**: elca005 (CHANGE THIS!)
- **Ports**: 9999 (Login), 9998/9997 (Game), 9977 (Shared)

## ⚠️ Important Notes

1. **Change default passwords** before production use
2. **Update IP addresses** in config files
3. **Install STLPort** or modify Makefiles for modern C++
4. **Check logs** in `/home/darkeden/vs/log/` for errors

## 📖 Full Documentation

See [README.md](README.md) for complete setup instructions.

