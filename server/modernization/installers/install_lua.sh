#!/bin/bash
# Install Lua 5.1.3 to /usr/local/lua-5.1.3

# This script is in modernization/installers/, so go up two levels to server/
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"

echo "Installing Lua 5.1.3..."

# Navigate to Lua source directory
cd "$PROJECT_ROOT/dev-workstation/lua-5.1.3"

# Build Lua
echo "Building Lua..."
make linux

# Install to /usr/local/lua-5.1.3
echo "Installing Lua to /usr/local/lua-5.1.3..."
sudo make install INSTALL_TOP=/usr/local/lua-5.1.3

# Verify installation
if [ -f /usr/local/lua-5.1.3/include/lua.h ]; then
    echo "✅ Lua installed successfully!"
    echo "Location: /usr/local/lua-5.1.3/include/lua.h"
else
    echo "❌ Installation failed - lua.h not found"
    exit 1
fi

