#!/bin/bash
# DarkEden v670 Server - Fresh Ubuntu Server Setup Script
# This script sets up a completely fresh Ubuntu server for building the DarkEden server
# Usage: ./setup_fresh_ubuntu.sh

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

echo "=========================================="
echo "DarkEden v670 Server - Fresh Ubuntu Setup"
echo "=========================================="
echo ""

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    print_error "Please do not run as root. The script will use sudo when needed."
    exit 1
fi

# Step 1: Update system packages
print_info "Step 1/12: Updating system packages..."
sudo apt update
sudo apt upgrade -y
print_success "System updated"

# Step 2: Install essential build tools
print_info "Step 2/12: Installing build tools..."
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

GCC_VERSION=$(gcc --version | head -n1 | awk '{print $NF}')
print_success "Build tools installed (GCC: $GCC_VERSION)"

# Step 3: Install MySQL/MariaDB
print_info "Step 3/12: Installing MySQL/MariaDB..."
sudo apt install -y \
    mariadb-server \
    mariadb-client \
    libmariadb-dev \
    libmariadb-dev-compat

# Start and enable MySQL service
sudo systemctl start mariadb
sudo systemctl enable mariadb
print_success "MySQL/MariaDB installed and started"

# Step 4: Install Lua 5.1
print_info "Step 4/12: Installing Lua 5.1..."
sudo apt install -y \
    lua5.1 \
    liblua5.1-0-dev

# Check Lua version
if command -v lua5.1 &> /dev/null; then
    LUA_VERSION=$(lua5.1 -v 2>&1 | head -n1)
    print_success "Lua installed: $LUA_VERSION"
else
    print_warning "System Lua 5.1 not found"
fi

# Step 5: Install Xerces-C++
print_info "Step 5/12: Installing Xerces-C++..."
sudo apt install -y \
    libxerces-c-dev

XERCES_VERSION=$(pkg-config --modversion xerces-c 2>/dev/null || echo "installed")
print_success "Xerces-C++ installed (version: $XERCES_VERSION)"

# Step 6: Install FreeTDS (for database connectivity)
print_info "Step 6/12: Installing FreeTDS..."
sudo apt install -y \
    freetds-dev \
    freetds-bin
print_success "FreeTDS installed"

# Step 7: Install ICU (International Components for Unicode)
print_info "Step 7/12: Installing ICU..."
sudo apt install -y \
    libicu-dev
print_success "ICU installed"

# Step 8: Install additional dependencies
print_info "Step 8/12: Installing additional dependencies..."
sudo apt install -y \
    zlib1g-dev \
    libssl-dev \
    libncurses5-dev \
    libcurl4-openssl-dev
print_success "Additional dependencies installed"

# Step 9: Create darkeden user and directory structure
print_info "Step 9/12: Creating darkeden user and directory structure..."
if ! id "darkeden" &>/dev/null; then
    sudo useradd -m -s /bin/bash darkeden
    print_success "User 'darkeden' created"
else
    print_info "User 'darkeden' already exists"
fi

# Create directory structure
sudo mkdir -p /home/darkeden/vs/{bin,conf,data,lib,script,log}
sudo chown -R darkeden:darkeden /home/darkeden/vs
print_success "Directory structure created at /home/darkeden/vs"

# Step 10: Set up MySQL database
print_info "Step 10/12: Setting up MySQL database..."
sudo mysql <<EOF
CREATE DATABASE IF NOT EXISTS DARKEDEN;
CREATE DATABASE IF NOT EXISTS USERINFO;
CREATE USER IF NOT EXISTS 'elcastle'@'localhost' IDENTIFIED BY 'elca005';
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'localhost';
FLUSH PRIVILEGES;
EOF

# Configure MySQL SQL mode
sudo mysql <<EOF
SET GLOBAL sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
EOF

print_success "MySQL database configured"
print_info "  Database: DARKEDEN, USERINFO"
print_info "  User: elcastle"
print_info "  Password: elca005"

# Step 11: Find MySQL library paths
print_info "Step 11/12: Configuring MySQL library paths..."
MYSQL_LIB_PATH=$(mysql_config --libs 2>/dev/null | grep -oP '(?<=-L)[^\s]+' | head -1 || echo "/usr/lib/x86_64-linux-gnu")
MYSQL_INCLUDE_PATH=$(mysql_config --include 2>/dev/null | grep -oP '(?<=-I)[^\s]+' | head -1 || echo "/usr/include/mariadb")

print_info "MySQL lib path: $MYSQL_LIB_PATH"
print_info "MySQL include path: $MYSQL_INCLUDE_PATH"

# Step 12: Display summary and next steps
echo ""
echo "=========================================="
echo "Setup Complete!"
echo "=========================================="
echo ""
print_success "Installed components:"
echo "  - GCC: $GCC_VERSION"
echo "  - MySQL/MariaDB: $(mysql --version 2>&1 | awk '{print $5}' || echo 'installed')"
echo "  - Lua: $(lua5.1 -v 2>&1 | awk '{print $2}')"
echo "  - Xerces-C++: $XERCES_VERSION"
echo "  - FreeTDS: $(tsql -C 2>/dev/null | grep Version || echo 'installed')"
echo "  - ICU: $(pkg-config --modversion icu-uc 2>/dev/null || echo 'installed')"
echo ""
print_success "Directory structure:"
echo "  /home/darkeden/vs/"
echo "    ├── bin/     (for server binaries)"
echo "    ├── conf/    (for configuration files)"
echo "    ├── data/    (for game data files)"
echo "    ├── lib/     (for libraries)"
echo "    ├── script/  (for Lua scripts)"
echo "    └── log/     (for log files)"
echo ""
print_warning "Next Steps:"
echo "  1. Copy your server files to the server"
echo "  2. Copy dev-workstation to appropriate location"
echo "  3. Navigate to dev-workstation directory"
echo "  4. Run: ./build.sh all"
echo "  5. Copy built binaries to /home/darkeden/vs/bin/"
echo ""
print_info "To test MySQL connection:"
echo "  mysql -u elcastle -pelca005 DARKEDEN"
echo ""
print_info "To switch to darkeden user:"
echo "  sudo su - darkeden"
echo ""
echo "=========================================="

