#!/bin/bash

# DarkEden v670 Server - WSL Ubuntu 24 Setup Script
# This script sets up the development environment for building the server

set -e  # Exit on error

echo "=========================================="
echo "DarkEden v670 Server - WSL Setup"
echo "Ubuntu 24.04 LTS"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    print_error "Please do not run as root. The script will use sudo when needed."
    exit 1
fi

# Detect project root (this script is in modernization/installers/)
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"

print_status "Project root: $PROJECT_ROOT"

# Check if we're in the right directory
if [ ! -d "$PROJECT_ROOT/dev-workstation" ]; then
    print_error "Cannot find 'dev-workstation' directory. Expected at: $PROJECT_ROOT/dev-workstation"
    print_error "Please run this script from the server directory or ensure dev-workstation exists."
    exit 1
fi

print_status "Starting setup..."

# Step 1: Update system packages
print_status "Step 1/15: Updating system packages..."
sudo apt update
sudo apt upgrade -y

# Step 2: Install essential build tools
print_status "Step 2/15: Installing build tools..."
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
    pkg-config

# Check GCC version
GCC_VERSION=$(gcc --version | head -n1 | awk '{print $NF}')
print_status "GCC version: $GCC_VERSION"

# Step 3: Install MySQL/MariaDB
print_status "Step 3/15: Installing MySQL/MariaDB..."
sudo apt install -y \
    mariadb-server \
    mariadb-client \
    libmariadb-dev \
    libmariadb-dev-compat

# Start MySQL service
sudo systemctl start mariadb
sudo systemctl enable mariadb

# Step 4: Install Lua 5.1 (system package first, then compile from source if needed)
print_status "Step 4/15: Installing Lua 5.1..."
sudo apt install -y \
    lua5.1 \
    liblua5.1-0-dev

# Check Lua version
if command -v lua5.1 &> /dev/null; then
    LUA_VERSION=$(lua5.1 -v 2>&1 | head -n1)
    print_status "System Lua: $LUA_VERSION"
else
    print_warning "System Lua 5.1 not found, will compile from source"
fi

# Step 5: Compile Lua 5.1.3 from source (we have it in dev-workstation)
print_status "Step 5/15: Compiling Lua 5.1.3 from source..."
LUA_SRC="$PROJECT_ROOT/dev-workstation/lua-5.1.3"
if [ -d "$LUA_SRC" ]; then
    cd "$LUA_SRC"
    if [ ! -f "src/liblua.a" ]; then
        print_status "Building Lua 5.1.3..."
        make linux
        sudo make install INSTALL_TOP=/usr/local/lua-5.1.3
        print_status "Lua 5.1.3 installed to /usr/local/lua-5.1.3"
    else
        print_status "Lua 5.1.3 already compiled"
    fi
    cd "$PROJECT_ROOT"
else
    print_warning "Lua 5.1.3 source not found, using system Lua"
fi

# Step 6: Install Xerces-C++
print_status "Step 6/15: Installing Xerces-C++..."
sudo apt install -y \
    libxerces-c-dev

# Check if we have Xerces-C in dev-workstation
XERCES_SRC="$PROJECT_ROOT/dev-workstation/xerces-c"
if [ -d "$XERCES_SRC" ]; then
    print_status "Found Xerces-C in dev-workstation, creating symlink..."
    sudo mkdir -p /usr/local/lib/xerces-c
    sudo ln -sf "$XERCES_SRC/include" /usr/local/lib/xerces-c/include || true
    sudo ln -sf "$XERCES_SRC/lib" /usr/local/lib/xerces-c/lib || true
fi

# Step 7: Install FreeTDS (for database connectivity)
print_status "Step 7/15: Installing FreeTDS..."
sudo apt install -y \
    freetds-dev \
    freetds-bin

# Step 8: Install ICU (International Components for Unicode)
print_status "Step 8/15: Installing ICU..."
sudo apt install -y \
    libicu-dev

# Step 9: Install other dependencies
print_status "Step 9/15: Installing additional dependencies..."
sudo apt install -y \
    zlib1g-dev \
    libssl-dev \
    libncurses5-dev

# Step 10: Handle STLPort - Try to use modern libstdc++ first
print_status "Step 10/15: Setting up STLPort alternative..."

# Check if STLPort is needed
if grep -r "lstlport\|/usr/include/STL" "$PROJECT_ROOT/dev-workstation/src" > /dev/null 2>&1; then
    print_warning "STLPort dependency detected in Makefiles"
    print_warning "Creating symlink to modern C++ STL headers..."
    
    # Create /usr/include/STL symlink pointing to modern C++ headers
    sudo mkdir -p /usr/include/STL
    # Symlink to system C++ headers
    sudo ln -sf /usr/include/c++/*/bits /usr/include/STL/bits 2>/dev/null || true
    sudo ln -sf /usr/include/c++/*/ext /usr/include/STL/ext 2>/dev/null || true
    
    # Create a minimal stlport version header
    sudo mkdir -p /usr/include/STL/stl
    echo "#define _STLPORT_VERSION 0x460" | sudo tee /usr/include/STL/stl/_stlport_version.h > /dev/null
    
    print_warning "STLPort compatibility layer created"
    print_warning "You may need to remove -lstlport from Makefiles and use -std=c++98"
else
    print_status "No STLPort dependency found"
fi

# Step 11: Set up MySQL paths
print_status "Step 11/15: Setting up MySQL paths..."

# Find MySQL library path
MYSQL_LIB_PATH=$(mysql_config --libs 2>/dev/null | grep -oP '(?<=-L)[^\s]+' | head -1 || echo "/usr/lib/x86_64-linux-gnu")
MYSQL_INCLUDE_PATH=$(mysql_config --include 2>/dev/null | grep -oP '(?<=-I)[^\s]+' | head -1 || echo "/usr/include/mariadb")

print_status "MySQL lib path: $MYSQL_LIB_PATH"
print_status "MySQL include path: $MYSQL_INCLUDE_PATH"

# Create symlink for old MySQL path if needed
if [ ! -d "/usr/local/lib/mysql" ]; then
    sudo mkdir -p /usr/local/lib/mysql
    sudo ln -sf "$MYSQL_LIB_PATH/libmariadbclient.a" /usr/local/lib/mysql/libmysqlclient.a 2>/dev/null || true
    sudo ln -sf "$MYSQL_LIB_PATH/libmariadb.so"* /usr/local/lib/mysql/ 2>/dev/null || true
    print_status "Created MySQL compatibility symlinks"
fi

# Step 12: Set up MySQL database
print_status "Step 12/15: Setting up MySQL database..."

# Create database and user
print_status "Creating database and user..."
sudo mysql <<EOF
CREATE DATABASE IF NOT EXISTS DARKEDEN;
CREATE USER IF NOT EXISTS 'elcastle'@'localhost' IDENTIFIED BY 'elca005';
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';
FLUSH PRIVILEGES;
EOF

print_status "Database setup complete!"

# Step 13: Create necessary directories
print_status "Step 13/15: Creating build directories..."
mkdir -p "$PROJECT_ROOT/dev-workstation/bin"
mkdir -p "$PROJECT_ROOT/dev-workstation/lib"
mkdir -p "$PROJECT_ROOT/dev-workstation/log"
mkdir -p "$PROJECT_ROOT/dev-workstation/temp"

# Step 14: Check source code structure
print_status "Step 14/15: Verifying source code structure..."
if [ ! -d "$PROJECT_ROOT/dev-workstation/src/Core" ]; then
    print_error "Cannot find Core directory!"
    exit 1
fi

if [ ! -d "$PROJECT_ROOT/dev-workstation/src/server" ]; then
    print_error "Cannot find server directory!"
    exit 1
fi

print_status "Source code structure verified"

# Step 15: Create Makefile patch script
print_status "Step 15/15: Creating Makefile update helper..."

cat > "$PROJECT_ROOT/update_makefiles.sh" <<'UPDATESCRIPT'
#!/bin/bash
# Helper script to update Makefile paths for Ubuntu 24
# Works on Windows filesystems mounted in WSL

PROJECT_ROOT="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
SRC_DIR="$PROJECT_ROOT/dev-workstation/src"

echo "Updating Makefiles for Ubuntu 24 compatibility..."

# Find all Makefiles
find "$SRC_DIR" -name "Makefile" -type f | while read makefile; do
    echo "Processing: $makefile"
    
    # Backup original (skip if on Windows filesystem - will fail gracefully)
    cp "$makefile" "$makefile.bak.$(date +%Y%m%d)" 2>/dev/null || true
    
    # Create temp file for all edits (use process ID to avoid conflicts)
    temp_file="${makefile}.tmp.$$"
    cp "$makefile" "$temp_file"
    
    # Update MySQL path (if using old path)
    sed 's|/usr/local/lib/mysql|/usr/lib/x86_64-linux-gnu|g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    sed 's|/usr/local/mysql/lib/mysql|/usr/lib/x86_64-linux-gnu|g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Remove STL include directory (use standard C++ headers instead)
    sed 's|STLDIR.*=.*/usr/include/STL|# STLDIR removed - using standard C++ headers|g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    sed 's|-I$(STLDIR)||g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    sed 's|-I/usr/include/STL||g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Replace STL header paths in dependency lists (for make dependency tracking)
    sed 's|/usr/include/STL/iostream|iostream|g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    sed 's|/usr/include/STL/| |g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Add C++98 standard flag if not present
    if ! grep -q "std=c++98\|std=gnu++98" "$temp_file"; then
        sed 's/CCFLAGS.*=.*-Wall/CCFLAGS = -Wall -std=c++98/g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    fi
    
    # Remove STLPort library link (use modern STL)
    sed 's/-lstlport//g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Replace original with modified file
    mv "$temp_file" "$makefile"
    
    # Clean up any leftover temp files
    rm -f "${makefile}.tmp."* 2>/dev/null || true
done

echo "Makefiles updated! Review changes before building."
UPDATESCRIPT

# Try to make executable (will fail on Windows filesystem, but that's OK)
chmod +x "$PROJECT_ROOT/update_makefiles.sh" 2>/dev/null || print_warning "Could not set execute permissions (Windows filesystem - this is OK)"

# Display summary
echo ""
echo "=========================================="
echo "Setup Complete!"
echo "=========================================="
echo ""
print_status "Installed components:"
echo "  - GCC: $GCC_VERSION"
echo "  - MySQL/MariaDB: $(mysql --version 2>/dev/null | awk '{print $5}' || echo 'installed')"
if [ -f "/usr/local/lua-5.1.3/bin/lua" ]; then
    echo "  - Lua: $(/usr/local/lua-5.1.3/bin/lua -v 2>&1 | awk '{print $2}')"
else
    echo "  - Lua: $(lua5.1 -v 2>&1 | awk '{print $2}')"
fi
echo "  - Xerces-C++: $(pkg-config --modversion xerces-c 2>/dev/null || echo 'installed')"
echo ""
print_status "Database:"
echo "  - Database: DARKEDEN"
echo "  - User: elcastle"
echo "  - Password: elca005"
echo ""
print_warning "Next steps:"
echo "  1. Review Makefiles for path compatibility"
echo "  2. Run: ./update_makefiles.sh (to update paths)"
echo "  3. Try building: cd dev-workstation/src && make all"
echo "  4. Fix any compilation errors (GCC 13 is stricter than GCC 4.1)"
echo ""
print_status "To test MySQL connection:"
echo "  mysql -u elcastle -pelca005 DARKEDEN"
echo ""
print_warning "Important notes:"
echo "  - GCC 13 is much stricter than GCC 4.1.1"
echo "  - You may need to add -std=c++98 to CCFLAGS"
echo "  - STLPort has been replaced with modern libstdc++"
echo "  - Some code may need updates for modern C++"
echo ""
echo "=========================================="
