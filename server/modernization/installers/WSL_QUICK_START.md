# DarkEden v670 Server - WSL Quick Start Guide

## 🚀 Quick Start (5 Steps)

### Step 1: Install WSL and Ubuntu 24

**On Windows (PowerShell as Administrator):**

```powershell
wsl --install -d Ubuntu-24.04
```

**Or from Microsoft Store:** Search "Ubuntu 24.04 LTS" and install.

---

### Step 2: Open Ubuntu Terminal

Open Ubuntu 24.04 from Start Menu or run:

```powershell
wsl -d Ubuntu-24.04
```

---

### Step 3: Navigate to Project

```bash
# Navigate to your project (adjust path as needed)
cd /mnt/c/games/DarkEdenv670/DK670_Source/server

# Verify you're in the right place
ls -la
# Should see: dev-workstation, prod-environment, modernization, README.md
```

---

### Step 4: Run Setup Script

```bash
# Navigate to installers directory
cd modernization/installers

# Make script executable
chmod +x setup_wsl.sh

# Run setup (takes 5-10 minutes)
./setup_wsl.sh
```

**What it does:**
- Installs all dependencies (GCC, MySQL, Lua, Xerces-C, etc.)
- Sets up MySQL database
- Creates compatibility symlinks
- Prepares build environment

---

### Step 5: Build the Server

**Option A: Automated Build (Recommended)**

```bash
# Navigate to dev-workstation
cd ../../dev-workstation

# Build all servers (automated - handles everything)
./build.sh all

# Or build individual components:
./build_loginserver.sh
./build_sharedserver.sh
./build_gameserver.sh
```

**Option B: Manual Build**

```bash
# Navigate to dev-workstation
cd ../../dev-workstation

# Update Makefiles for Ubuntu 24 (optional, but recommended)
../modernization/installers/update_makefiles.sh

# Navigate to source
cd src

# Build
make all
```

**If build fails:**
- Check error messages in `dev-workstation/log/build.log`
- May need to add `-std=c++98` to Makefiles (already handled by update script)
- May need to fix deprecated C++ code for GCC 13
- See `dev-workstation/README_BUILD.md` for detailed build instructions

---

## ⚠️ Common Issues

### Issue 1: "Cannot find /usr/include/STL"

**Solution:** The setup script creates a compatibility symlink. If it fails:

```bash
sudo mkdir -p /usr/include/STL/stl
echo "#define _STLPORT_VERSION 0x460" | sudo tee /usr/include/STL/stl/_stlport_version.h
```

### Issue 2: "Cannot find MySQL libraries"

**Solution:** Check MySQL installation:

```bash
mysql_config --libs
mysql_config --include
```

Update Makefiles with correct paths.

### Issue 3: "Lua not found"

**Solution:** Lua should be compiled from source. Check:

```bash
ls -la /usr/local/lua-5.1.3/
```

If missing, compile manually:

```bash
cd dev-workstation/lua-5.1.3
make linux
sudo make install INSTALL_TOP=/usr/local/lua-5.1.3
```

### Issue 4: GCC errors (too strict)

**Solution:** Add to Makefile CCFLAGS:

```makefile
CCFLAGS = -Wall -c -g -std=c++98 -fpermissive
```

The `-fpermissive` flag allows some legacy code to compile.

---

## 📋 What's Different from Ubuntu 14?

| Component | Ubuntu 14 | Ubuntu 24 | Solution |
|-----------|-----------|-----------|----------|
| GCC | 4.1.1 | 13.x | Use `-std=c++98` flag |
| MySQL | Old MySQL | MariaDB | Compatibility symlinks |
| STLPort | Installed | Not available | Use modern libstdc++ |
| Lua | 5.1.3 | 5.1 (system) | Compile from source |
| Libraries | Old versions | Modern versions | May need code updates |

---

## 🔧 Manual Build Steps

If the setup script doesn't work, install manually:

```bash
# Essential tools
sudo apt update
sudo apt install -y build-essential gcc g++ make

# MySQL
sudo apt install -y mariadb-server libmariadb-dev

# Lua
sudo apt install -y lua5.1 liblua5.1-0-dev

# Other dependencies
sudo apt install -y libxerces-c-dev freetds-dev libicu-dev zlib1g-dev

# Start MySQL
sudo systemctl start mariadb
sudo systemctl enable mariadb

# Create database
sudo mysql -e "CREATE DATABASE DARKEDEN;"
sudo mysql -e "CREATE USER 'elcastle'@'localhost' IDENTIFIED BY 'elca005';"
sudo mysql -e "GRANT ALL ON DARKEDEN.* TO 'elcastle'@'localhost';"
```

---

## 📚 Next Steps

1. ✅ **Setup Complete** - Dependencies installed
2. ⏭️ **Fix Makefiles** - Update paths for Ubuntu 24 (run `update_makefiles.sh`)
3. ⏭️ **Build Server** - `cd dev-workstation && ./build.sh all`
4. ⏭️ **Fix Errors** - Address GCC 13 strictness issues
5. ⏭️ **Test Build** - Verify binaries are created in `dev-workstation/bin/`
6. ⏭️ **Configure** - Update config files in `dev-workstation/conf/`
7. ⏭️ **Run Server** - Test server startup

---

## 🆘 Need Help?

- Check `modernization/installers/WSL_SETUP.md` for detailed setup guide
- Check `README.md` in server root for project documentation
- Check `dev-workstation/README_BUILD.md` for build instructions
- Review error messages - GCC 13 gives helpful suggestions
- Check Makefiles for path issues

---

**Good luck! 🍀**

