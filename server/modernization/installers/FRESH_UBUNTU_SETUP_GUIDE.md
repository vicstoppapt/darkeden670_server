# Fresh Ubuntu Server Setup Guide - DarkEden v670

**Complete step-by-step guide for setting up a fresh Ubuntu server to build and run DarkEden v670 server.**

---

## 📋 Prerequisites

- Fresh Ubuntu 20.04, 22.04, or 24.04 LTS server
- Root or sudo access
- Internet connection
- At least 10GB free disk space

---

## 🚀 Quick Setup (Automated)

### Option 1: Using the Setup Script

```bash
# 1. Navigate to the installers directory
cd modernization/installers

# 2. Make it executable
chmod +x setup_fresh_ubuntu.sh

# 3. Run the setup script
./setup_fresh_ubuntu.sh
```

The script will:
- Install all required dependencies
- Set up MySQL database
- Create user and directory structure
- Configure everything automatically

**Time:** ~10-15 minutes

---

## 📝 Manual Setup (Step-by-Step)

If you prefer to do it manually or the script fails, follow these steps:

### Step 1: Update System

```bash
sudo apt update
sudo apt upgrade -y
```

### Step 2: Install Build Tools

```bash
sudo apt install -y \
    build-essential \
    gcc \
    g++ \
    make \
    cmake \
    git \
    curl \
    wget \
    vim \
    nano \
    pkg-config \
    unzip \
    tar
```

### Step 3: Install MySQL/MariaDB

```bash
sudo apt install -y \
    mariadb-server \
    mariadb-client \
    libmariadb-dev \
    libmariadb-dev-compat

# Start MySQL service
sudo systemctl start mariadb
sudo systemctl enable mariadb
```

### Step 4: Install Lua 5.1

```bash
sudo apt install -y \
    lua5.1 \
    liblua5.1-0-dev
```

### Step 5: Install Xerces-C++

```bash
sudo apt install -y \
    libxerces-c-dev
```

### Step 6: Install FreeTDS

```bash
sudo apt install -y \
    freetds-dev \
    freetds-bin
```

### Step 7: Install ICU Libraries

```bash
sudo apt install -y \
    libicu-dev
```

### Step 8: Install Additional Dependencies

```bash
sudo apt install -y \
    zlib1g-dev \
    libssl-dev \
    libncurses5-dev \
    libcurl4-openssl-dev
```

### Step 9: Create User and Directory Structure

```bash
# Create darkeden user
sudo useradd -m -s /bin/bash darkeden

# Create directory structure
sudo mkdir -p /home/darkeden/vs/{bin,conf,data,lib,script,log}

# Set ownership
sudo chown -R darkeden:darkeden /home/darkeden/vs
```

### Step 10: Set Up MySQL Database

```bash
# Create databases and user
sudo mysql <<EOF
CREATE DATABASE IF NOT EXISTS DARKEDEN;
CREATE DATABASE IF NOT EXISTS USERINFO;
CREATE USER IF NOT EXISTS 'elcastle'@'localhost' IDENTIFIED BY 'elca005';
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'localhost';
FLUSH PRIVILEGES;
EOF

# Configure SQL mode (required for DarkEden)
sudo mysql <<EOF
SET GLOBAL sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
EOF
```

### Step 11: Verify Installation

```bash
# Check GCC version
gcc --version

# Check MySQL
mysql --version

# Check Lua
lua5.1 -v

# Test MySQL connection
mysql -u elcastle -pelca005 DARKEDEN -e "SELECT 1;"
```

---

## 📦 Getting Server Files to /home/darkeden/vs

After setting up the system, you need to copy your server files. Here are the options:

### Option 1: Using Git (Recommended)

```bash
# Clone or pull your repository
cd /home/darkeden
git clone <your-repo-url> DarkEdenv670
# OR if you already have it
cd DarkEdenv670
git pull

# Copy dev-workstation to a working location
cp -r DK670_Source/server/dev-workstation /home/darkeden/dev-workstation
```

### Option 2: Using SCP (from your local machine)

```bash
# From your local machine (Windows/Mac/Linux)
scp -r dev-workstation user@your-server-ip:/home/darkeden/
scp -r prod-environment user@your-server-ip:/home/darkeden/
```

### Option 3: Using rsync

```bash
# From your local machine
rsync -avz dev-workstation/ user@your-server-ip:/home/darkeden/dev-workstation/
rsync -avz prod-environment/ user@your-server-ip:/home/darkeden/prod-environment/
```

### Option 4: Manual Upload

1. Compress the files on your local machine:
   ```bash
   tar -czf darkeden-server.tar.gz dev-workstation/ prod-environment/
   ```

2. Upload to server (using SFTP, FTP, or web interface)

3. Extract on server:
   ```bash
   cd /home/darkeden
   tar -xzf darkeden-server.tar.gz
   ```

---

## 🏗️ Building the Server

Once files are in place:

### Step 1: Navigate to dev-workstation

```bash
# If you copied the entire server directory structure:
cd /path/to/server/dev-workstation

# Or if you're working from the repository:
cd /home/darkeden/DarkEdenv670/DK670_Source/server/dev-workstation
```

### Step 2: Build All Servers

```bash
# Build all servers
./build.sh all

# OR build individually:
./build_loginserver.sh
./build_sharedserver.sh
./build_gameserver.sh
```

### Step 3: Copy Binaries to Production Location

```bash
# Copy binaries
cp bin/loginserver /home/darkeden/vs/bin/
cp bin/sharedserver /home/darkeden/vs/bin/
cp bin/gameserver /home/darkeden/vs/bin/

# Copy libraries
cp lib/*.a /home/darkeden/vs/lib/

# Copy data files
cp -r data/* /home/darkeden/vs/data/

# Copy scripts
cp -r script/* /home/darkeden/vs/script/

# Copy config files (and update paths)
cp conf/*.conf /home/darkeden/vs/conf/
```

### Step 4: Update Configuration Files

Edit the config files in `/home/darkeden/vs/conf/`:

**loginserver.conf:**
```
HomePath : /home/darkeden/vs
DB_HOST : 127.0.0.1
# ... other settings
```

**sharedserver.conf:**
```
HomePath : /home/darkeden/vs/bin
DB_HOST : 127.0.0.1
# ... other settings
```

**gameserver.conf:**
```
HomePath : /home/darkeden/vs
DB_HOST : 127.0.0.1
LoginServerIP: 127.0.0.1
SharedServerIP : 127.0.0.1
# ... other settings
```

---

## ✅ Verification Checklist

Before running the server, verify:

- [ ] All dependencies installed
- [ ] MySQL database created and accessible
- [ ] User `darkeden` created
- [ ] Directory `/home/darkeden/vs` exists with subdirectories
- [ ] Server files copied to appropriate locations
- [ ] Binaries built successfully
- [ ] Configuration files updated with correct paths
- [ ] Data files and scripts copied

---

## 🚀 Starting the Servers

### Start in Order:

1. **Login Server** (first):
   ```bash
   cd /home/darkeden/vs/bin
   ./loginserver -f ../conf/loginserver.conf
   ```

2. **Shared Server** (second):
   ```bash
   cd /home/darkeden/vs/bin
   ./sharedserver -f ../conf/sharedserver.conf
   ```

3. **Game Server** (last):
   ```bash
   cd /home/darkeden/vs/bin
   ./gameserver -f ../conf/gameserver.conf
   ```

### Using Startup Scripts

If you have startup scripts:
```bash
cd /home/darkeden/dev-workstation
./start_loginserver.sh
./start_sharedserver.sh
./start_gameserver.sh
```

---

## 🔧 Troubleshooting

### Issue: "mysql.h: No such file or directory"

**Solution:**
```bash
sudo apt install -y libmariadb-dev libmariadb-dev-compat
```

### Issue: "lua.h: No such file or directory"

**Solution:**
```bash
sudo apt install -y liblua5.1-0-dev
```

### Issue: "xercesc/...: No such file or directory"

**Solution:**
```bash
sudo apt install -y libxerces-c-dev
```

### Issue: MySQL connection fails

**Solution:**
```bash
# Check MySQL is running
sudo systemctl status mariadb

# Test connection
mysql -u elcastle -pelca005 DARKEDEN

# If connection fails, check user permissions
sudo mysql -e "SELECT User, Host FROM mysql.user WHERE User='elcastle';"
```

### Issue: Permission denied

**Solution:**
```bash
# Make sure darkeden user owns the files
sudo chown -R darkeden:darkeden /home/darkeden/vs
sudo chown -R darkeden:darkeden /home/darkeden/dev-workstation
```

---

## 📚 Additional Resources

- **Build Scripts:** Located in `dev-workstation/build*.sh`
- **Build Documentation:** Located in `dev-workstation/README_BUILD.md`
- **Configuration Files:** Located in `dev-workstation/conf/`
- **Modernization Docs:** Located in `modernization/docs/`
- **Architecture Documentation:** Located in `ARCHITECTURE.md` (server root)

---

## 🎯 Summary

**Quick Start Commands:**

```bash
# 1. Run setup (from modernization/installers directory)
cd modernization/installers
./setup_fresh_ubuntu.sh

# 2. Copy files to server (see "Getting Server Files" section)

# 3. Build (from dev-workstation directory)
cd ../../dev-workstation
./build.sh all

# 4. Copy to production
cp bin/* /home/darkeden/vs/bin/
cp lib/*.a /home/darkeden/vs/lib/
cp -r data/* /home/darkeden/vs/data/
cp -r script/* /home/darkeden/vs/script/
cp conf/*.conf /home/darkeden/vs/conf/

# 5. Update config paths to /home/darkeden/vs

# 6. Start servers
cd /home/darkeden/vs/bin
./loginserver -f ../conf/loginserver.conf &
./sharedserver -f ../conf/sharedserver.conf &
./gameserver -f ../conf/gameserver.conf &
```

---

**Last Updated:** December 21, 2025  
**Version:** DarkEden v670

