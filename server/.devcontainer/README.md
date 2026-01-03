# DarkEden v670 DevContainer Setup

## 🐳 What is a DevContainer?

A **devcontainer** (development container) is a Docker container that provides a consistent, isolated development environment. It includes all the tools and dependencies needed to build and run your project.

**Benefits:**
- ✅ Consistent environment across different machines
- ✅ No need to install dependencies on your host
- ✅ Isolated from your system
- ✅ Easy to share with team members
- ✅ Matches production environment

---

## 🚀 Quick Start

### Prerequisites

1. **Docker Desktop** (Windows/Mac) or **Docker Engine** (Linux)
   - Download: https://www.docker.com/products/docker-desktop
   - Make sure Docker is running

2. **Cursor** (or VS Code) with Dev Containers extension
   - Extension: "Dev Containers" (ms-vscode-remote.remote-containers)
   - Usually pre-installed in Cursor

### Setup Steps

1. **Open Project in Cursor:**
   - File → Open Folder
   - Navigate to: `DK670_Source/server/`

2. **Open in Container:**
   - Press `F1` or `Ctrl+Shift+P`
   - Type: "Dev Containers: Reopen in Container"
   - Select it
   - Wait for container to build (first time takes 5-10 minutes)

3. **Container will:**
   - Build Docker image with all dependencies
   - Install extensions
   - Run setup script
   - Mount your source code

4. **You're ready!**
   - Terminal opens in container
   - All dependencies installed
   - Start coding and building

---

## 📁 DevContainer Structure

```
.devcontainer/
├── devcontainer.json    # Container configuration
├── Dockerfile          # Container image definition
├── setup.sh           # Post-create setup script
└── README.md          # This file
```

---

## 🔧 What's Included

### Base System
- **Ubuntu 22.04 LTS** (modern, stable)
- **Build tools**: gcc, g++, make, cmake
- **Git**: Version control

### Dependencies Installed

1. **MySQL**
   - Server and client
   - Development libraries
   - Pre-configured database: `DARKEDEN`

2. **Lua 5.1.3**
   - Compiled from source
   - Installed to: `/usr/local/lua-5.1.3/`
   - Exact version match

3. **Xerces-C++**
   - XML parsing library
   - From Ubuntu packages

4. **FreeTDS**
   - Sybase database support
   - Provides `libsybdb`

5. **ICU**
   - Unicode support libraries
   - `libicu-dev` package

6. **Other Tools**
   - zlib, openssl
   - vim, nano (editors)
   - curl, wget

### Extensions Installed

- **C/C++** (Microsoft) - IntelliSense, debugging
- **C/C++ Extension Pack** - Complete C++ support
- **CMake Tools** - CMake support
- **Lua** (sumneko) - Lua language support
- **Makefile Tools** - Makefile support

---

## 🛠️ Usage

### Building the Server

Once container is running:

```bash
# Navigate to source
cd /workspace/src

# Build all servers
make all

# Or build individually
make allloginserver
make allgameserver
make allsharedserver
```

### Accessing MySQL

```bash
# MySQL is running in container
mysql -u elcastle -p
# Password: elca005

# Or from host (port 3306 forwarded)
mysql -h localhost -P 3306 -u elcastle -p
```

### Running Servers

```bash
# Binaries are built to:
/workspace/bin/gameserver
/workspace/bin/loginserver
/workspace/bin/sharedserver

# Or use production binaries:
cd /workspace/prod-environment/darkeden/vs/bin
./loginserver &
./sharedserver &
./gameserver &
```

---

## 🔄 Workflow

### Daily Development

1. **Open Cursor**
2. **Reopen in Container** (if not already)
3. **Edit code** in Cursor
4. **Build** in integrated terminal: `make all`
5. **Test** servers
6. **Commit** changes with Git

### Making Changes

- **Edit source code**: Files are mounted, changes persist
- **Edit Makefiles**: Update paths if needed
- **Edit configs**: In `prod-environment/darkeden/vs/conf/`

---

## ⚙️ Configuration

### Port Forwarding

Ports automatically forwarded to host:
- `9999` - LoginServer
- `9998` - GameServer TCP
- `9997` - GameServer UDP
- `9977` - SharedServer
- `3306` - MySQL
- `5000`, `5001` - Log Servers

### Volume Mounts

- **Source code**: `dev-workstation/` → `/workspace`
- **Production files**: `prod-environment/` → `/workspace/prod-environment`

### Environment Variables

- `DEBIAN_FRONTEND=noninteractive` - Avoid prompts
- `LANG=en_US.UTF-8` - English locale
- `PATH` - Includes Lua binaries

---

## 🐛 Troubleshooting

### Container Won't Build

**Issue**: Docker build fails
- **Solution**: Check Docker is running
- **Solution**: Check internet connection (needs to download packages)

### MySQL Won't Start

**Issue**: MySQL service fails
- **Solution**: Run `sudo service mysql start` manually
- **Solution**: Check logs: `sudo tail -f /var/log/mysql/error.log`

### Build Errors

**Issue**: `make` fails with missing libraries
- **Solution**: Check `setup.sh` ran successfully
- **Solution**: Manually create symlinks (see setup.sh for examples)
- **Solution**: Update Makefile paths to match container

### Can't Find Files

**Issue**: Source files not visible
- **Solution**: Check workspace folder is mounted correctly
- **Solution**: Verify `devcontainer.json` workspaceMount path

### Port Conflicts

**Issue**: Port already in use
- **Solution**: Change port in `devcontainer.json` forwardPorts
- **Solution**: Stop conflicting services on host

---

## 📝 Customization

### Change Base Image

Edit `.devcontainer/Dockerfile`:
```dockerfile
FROM ubuntu:20.04  # Change to different Ubuntu version
```

### Add More Dependencies

Edit `.devcontainer/Dockerfile`:
```dockerfile
RUN apt-get install -y \
    your-package-here
```

### Modify Setup Script

Edit `.devcontainer/setup.sh` to add custom setup steps.

### Add More Extensions

Edit `.devcontainer/devcontainer.json`:
```json
"extensions": [
    "ms-vscode.cpptools",
    "your-extension-id"
]
```

---

## 🔗 Related Documentation

- **Server README**: `../README.md` - Complete setup guide
- **Quick Start**: `../QUICK_START.md` - Quick reference
- **Structure**: `../STRUCTURE.md` - Directory structure

---

## ✅ Advantages Over Local Setup

| Feature | Local Setup | DevContainer |
|---------|------------|--------------|
| **Dependency Management** | Manual install | Automatic |
| **Environment Consistency** | Varies by machine | Same everywhere |
| **Isolation** | Affects system | Isolated |
| **Easy Sharing** | Complex | Just share config |
| **Clean Removal** | Hard to clean | Delete container |
| **Multiple Projects** | Conflicts | Separate containers |

---

## 🎯 Next Steps

1. **Build container** (first time)
2. **Open in container**
3. **Verify setup**: Check MySQL, Lua, dependencies
4. **Update Makefiles** if paths need adjustment
5. **Build server**: `make all`
6. **Start developing!**

---

**Last Updated:** 2024
**For:** DarkEden v670 Development Environment

