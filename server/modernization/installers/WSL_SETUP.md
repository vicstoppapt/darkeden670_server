# DarkEden v670 Server - WSL Ubuntu 24 Setup Guide

## 🎯 Goal

Get the DarkEden v670 server running on WSL with Ubuntu 24.04, then create a devcontainer for consistent development.

---

## 📋 Prerequisites

1. **Windows 10/11** with WSL2 enabled
2. **Ubuntu 24.04** installed in WSL
3. **Basic Linux knowledge**

---

## 🚀 Step 1: Install WSL and Ubuntu 24

### On Windows (PowerShell as Administrator):

```powershell
# Enable WSL2
wsl --install

# Or if WSL is already installed, set default version
wsl --set-default-version 2

# Install Ubuntu 24.04
wsl --install -d Ubuntu-24.04

# Or download from Microsoft Store: "Ubuntu 24.04 LTS"
```

### Verify Installation:

```bash
wsl --list --verbose
# Should show Ubuntu-24.04 with VERSION 2
```

---

## 🔧 Step 2: Initial WSL Setup

Open Ubuntu 24.04 terminal and run:

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install essential build tools
sudo apt install -y build-essential git curl wget

# Verify GCC version (should be 13.x)
gcc --version
```

---

## 📦 Step 3: Run Setup Script

We'll create a setup script that handles all dependencies. First, let's prepare:

```bash
# Navigate to your project (adjust path as needed)
cd /mnt/c/games/DarkEdenv670/DK670_Source/server

# Navigate to installers directory
cd modernization/installers

# Make setup script executable
chmod +x setup_wsl.sh

# Run setup script
./setup_wsl.sh
```

---

## ⚠️ Migration Challenges (Ubuntu 14 → 24)

### Known Issues:

1. **GCC Version**: Ubuntu 14 used GCC 4.1.1 → Ubuntu 24 uses GCC 13.x
   - **Solution**: Use `-std=c++98` flag, may need code fixes

2. **MySQL**: Old MySQL → Modern MariaDB/MySQL 8
   - **Solution**: Update connection code if needed

3. **STLPort**: May not be available
   - **Solution**: Use modern libstdc++ or compile STLPort from source

4. **Library Versions**: Old library versions → Modern versions
   - **Solution**: Install compatible versions or update code

---

## 📝 Next Steps

1. Run the setup script (see below)
2. Fix any compilation errors
3. Configure MySQL database
4. Test server startup
5. Create devcontainer for consistency

---

**Let's start with the setup script!**
