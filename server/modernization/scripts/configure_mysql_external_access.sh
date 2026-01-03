#!/bin/bash

# MySQL External Access Configuration Script
# Purpose: Configure MySQL 8.0 to accept connections from Windows (DBeaver)

set -e

echo "=========================================="
echo "MySQL External Access Configuration"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo -e "${RED}Error: This script must be run with sudo${NC}"
    echo "Usage: sudo bash configure_mysql_external_access.sh"
    exit 1
fi

MYSQL_CONFIG="/etc/mysql/mysql.conf.d/mysqld.cnf"
BACKUP_FILE="${MYSQL_CONFIG}.backup.$(date +%Y%m%d_%H%M%S)"

echo "Step 1: Backup current MySQL configuration..."
cp "$MYSQL_CONFIG" "$BACKUP_FILE"
echo -e "${GREEN}✓${NC} Backup created: $BACKUP_FILE"
echo ""

echo "Step 2: Check current bind-address setting..."
CURRENT_BIND=$(grep -E "^bind-address" "$MYSQL_CONFIG" | head -1 || echo "not found")
echo "Current setting: $CURRENT_BIND"
echo ""

echo "Step 3: Update bind-address to 0.0.0.0 (allow all interfaces)..."
if grep -q "^bind-address" "$MYSQL_CONFIG"; then
    # Replace existing bind-address line
    sed -i 's/^bind-address[[:space:]]*=.*/bind-address		= 0.0.0.0/' "$MYSQL_CONFIG"
    echo -e "${GREEN}✓${NC} Updated bind-address"
else
    # Add new bind-address line
    echo "bind-address		= 0.0.0.0" >> "$MYSQL_CONFIG"
    echo -e "${GREEN}✓${NC} Added bind-address"
fi

# Also update mysqlx-bind-address if it exists
if grep -q "^mysqlx-bind-address" "$MYSQL_CONFIG"; then
    sed -i 's/^mysqlx-bind-address[[:space:]]*=.*/mysqlx-bind-address	= 0.0.0.0/' "$MYSQL_CONFIG"
    echo -e "${GREEN}✓${NC} Updated mysqlx-bind-address"
fi

echo ""
echo "Step 4: Verify changes..."
NEW_BIND=$(grep -E "^bind-address" "$MYSQL_CONFIG" | head -1)
echo "New setting: $NEW_BIND"
echo ""

echo "Step 5: Restart MySQL service..."
if systemctl is-active --quiet mysql; then
    systemctl restart mysql
    echo -e "${GREEN}✓${NC} MySQL restarted"
else
    systemctl start mysql
    echo -e "${GREEN}✓${NC} MySQL started"
fi

echo ""
echo "Step 6: Wait for MySQL to be ready..."
sleep 3

echo ""
echo "Step 7: Verify MySQL is listening on all interfaces..."
if netstat -tlnp 2>/dev/null | grep -q ":3306.*0.0.0.0" || ss -tlnp 2>/dev/null | grep -q ":3306.*0.0.0.0"; then
    echo -e "${GREEN}✓${NC} MySQL is listening on 0.0.0.0:3306"
    netstat -tlnp 2>/dev/null | grep :3306 || ss -tlnp 2>/dev/null | grep :3306
else
    echo -e "${YELLOW}⚠${NC} Could not verify listening address. Please check manually:"
    echo "   sudo netstat -tlnp | grep :3306"
fi

echo ""
echo "=========================================="
echo "Configuration Complete!"
echo "=========================================="
echo ""
echo "Next Steps:"
echo "1. Get WSL IP address: hostname -I"
echo "2. Configure user permissions (run MySQL commands):"
echo ""
echo "   mysql -u root -p"
echo "   CREATE USER IF NOT EXISTS 'elcastle'@'%' IDENTIFIED BY 'elca005';"
echo "   GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'%';"
echo "   GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'%';"
echo "   ALTER USER 'elcastle'@'%' IDENTIFIED WITH mysql_native_password BY 'elca005';"
echo "   FLUSH PRIVILEGES;"
echo ""
echo "3. In DBeaver, connect using:"
echo "   Host: <WSL_IP> (run: hostname -I)"
echo "   Port: 3306"
echo "   User: elcastle"
echo "   Password: elca005"
echo ""
echo -e "${YELLOW}Note:${NC} Backup saved to: $BACKUP_FILE"
echo ""

