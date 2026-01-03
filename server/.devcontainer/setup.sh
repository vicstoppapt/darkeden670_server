#!/bin/bash
# Post-create setup script for DarkEden v670 devcontainer

set -e

echo "🚀 Setting up DarkEden v670 development environment..."

# Create symlinks for Lua (if needed)
if [ ! -L /usr/local/lib/liblua.a ]; then
    echo "Creating Lua library symlinks..."
    sudo ln -sf /usr/local/lua-5.1.3/lib/liblua.a /usr/local/lib/liblua.a 2>/dev/null || true
    sudo ln -sf /usr/local/lua-5.1.3/include /usr/local/include/lua-5.1.3 2>/dev/null || true
fi

# Create symlink for FreeTDS (Sybase)
if [ ! -L /usr/lib/libsybdb.a ]; then
    echo "Creating FreeTDS symlinks..."
    sudo find /usr/lib -name "libsybdb.a" -exec sudo ln -sf {} /usr/lib/libsybdb.a \; 2>/dev/null || true
fi

# Setup MySQL (if not already running)
if ! pgrep -x "mysqld" > /dev/null; then
    echo "Setting up MySQL..."
    sudo service mysql start || true
fi

# Create database and user (if not exists)
echo "Setting up database..."
sudo mysql -e "CREATE DATABASE IF NOT EXISTS DARKEDEN CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" || true
sudo mysql -e "CREATE USER IF NOT EXISTS 'elcastle'@'localhost' IDENTIFIED BY 'elca005';" || true
sudo mysql -e "GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';" || true
sudo mysql -e "FLUSH PRIVILEGES;" || true

# Create STL directory symlink (for Makefiles expecting /usr/include/STL)
if [ ! -d /usr/include/STL ]; then
    echo "Creating STL directory symlink..."
    sudo mkdir -p /usr/include/STL || true
    # Link to modern C++ headers (Makefiles may need updating)
    sudo ln -sf /usr/include/c++/* /usr/include/STL/ 2>/dev/null || true
fi

# Create MySQL lib directory symlink (for Makefiles)
if [ ! -d /usr/local/mysql/lib/mysql ]; then
    echo "Creating MySQL lib symlink..."
    sudo mkdir -p /usr/local/mysql/lib/mysql || true
    sudo find /usr/lib -name "libmysqlclient.a" -o -name "libmysqlclient.so*" | \
        xargs -I {} sudo ln -sf {} /usr/local/mysql/lib/mysql/ 2>/dev/null || true
fi

# Set up source directory structure
if [ -d "/workspace/src" ]; then
    echo "Source directory found at /workspace/src"
    cd /workspace/src
    echo "Current directory: $(pwd)"
    echo "Files in src: $(ls -la | head -20)"
fi

echo "✅ Development environment setup complete!"
echo ""
echo "📝 Next steps:"
echo "1. Navigate to: cd /workspace/src"
echo "2. Update Makefile paths if needed"
echo "3. Build: make all"
echo ""
echo "💡 Tips:"
echo "- MySQL is running on port 3306"
echo "- Database: DARKEDEN"
echo "- User: elcastle / Password: elca005"
echo "- Check Makefiles for path updates"

