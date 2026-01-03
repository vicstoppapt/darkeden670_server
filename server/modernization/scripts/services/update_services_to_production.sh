#!/bin/bash
# Update systemd services to use production binaries and configs
# This script updates the installed services to point to production environment

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print functions
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    print_error "This script must be run as root (use sudo)"
    exit 1
fi

# Paths
PROD_BIN_DIR="/mnt/c/games/DarkEdenv670/server/prod-environment/darkeden/vs/bin"
PROD_CONF_DIR="/mnt/c/games/DarkEdenv670/server/prod-environment/darkeden/vs/conf"
PROD_LOG_DIR="/mnt/c/games/DarkEdenv670/server/prod-environment/darkeden/vs/log"
SYSTEMD_DIR="/etc/systemd/system"

# Check if production binaries exist
if [ ! -f "$PROD_BIN_DIR/loginserver" ]; then
    print_error "Production loginserver not found: $PROD_BIN_DIR/loginserver"
    exit 1
fi

if [ ! -f "$PROD_BIN_DIR/sharedserver" ]; then
    print_error "Production sharedserver not found: $PROD_BIN_DIR/sharedserver"
    exit 1
fi

# Check if production configs exist
if [ ! -f "$PROD_CONF_DIR/loginserver.conf" ]; then
    print_error "Production loginserver.conf not found: $PROD_CONF_DIR/loginserver.conf"
    exit 1
fi

if [ ! -f "$PROD_CONF_DIR/sharedserver.conf" ]; then
    print_error "Production sharedserver.conf not found: $PROD_CONF_DIR/sharedserver.conf"
    exit 1
fi

# Create log directory if it doesn't exist
mkdir -p "$PROD_LOG_DIR"

print_info "Updating systemd services to use production environment..."
echo ""

# Backup existing service files
print_info "Creating backup of existing service files..."
BACKUP_DIR="/etc/systemd/system/backup_services_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"
cp "$SYSTEMD_DIR/darked-loginserver.service" "$BACKUP_DIR/" 2>/dev/null || true
cp "$SYSTEMD_DIR/darked-sharedserver.service" "$BACKUP_DIR/" 2>/dev/null || true
print_success "Backup created in $BACKUP_DIR"
echo ""

# Update Login Server service
print_info "Updating darked-loginserver.service..."
cat > "$SYSTEMD_DIR/darked-loginserver.service" <<EOF
[Unit]
Description=DarkEden v670 Login Server (Production)
After=network.target mysql.service
Wants=mysql.service

[Service]
Type=simple
User=vicstoppa
WorkingDirectory=$PROD_BIN_DIR
ExecStart=$PROD_BIN_DIR/loginserver -f $PROD_CONF_DIR/loginserver.conf
ExecStop=/bin/kill -TERM \$MAINPID
Restart=on-failure
RestartSec=10
StandardOutput=append:$PROD_LOG_DIR/loginserver.log
StandardError=append:$PROD_LOG_DIR/loginserver.log

# Resource limits
LimitNOFILE=65536

[Install]
WantedBy=multi-user.target
EOF
print_success "Login Server service updated"

# Update Shared Server service
print_info "Updating darked-sharedserver.service..."
cat > "$SYSTEMD_DIR/darked-sharedserver.service" <<EOF
[Unit]
Description=DarkEden v670 Shared Server (Production)
After=network.target mysql.service darked-loginserver.service
Wants=mysql.service
Requires=darked-loginserver.service

[Service]
Type=simple
User=vicstoppa
WorkingDirectory=$PROD_BIN_DIR
ExecStart=$PROD_BIN_DIR/sharedserver -f $PROD_CONF_DIR/sharedserver.conf
ExecStop=/bin/kill -TERM \$MAINPID
Restart=on-failure
RestartSec=10
StandardOutput=append:$PROD_LOG_DIR/sharedserver.log
StandardError=append:$PROD_LOG_DIR/sharedserver.log

# Resource limits
LimitNOFILE=65536

[Install]
WantedBy=multi-user.target
EOF
print_success "Shared Server service updated"

# Reload systemd
print_info "Reloading systemd daemon..."
systemctl daemon-reload
print_success "Systemd daemon reloaded"

echo ""
echo "=========================================="
print_success "Services Updated to Production!"
echo "=========================================="
echo ""
print_info "Service files updated to use:"
echo "  - Binaries: $PROD_BIN_DIR"
echo "  - Configs: $PROD_CONF_DIR"
echo "  - Logs: $PROD_LOG_DIR"
echo ""
print_warning "Services need to be restarted to apply changes:"
echo "  sudo systemctl restart darked-loginserver.service"
echo "  sudo systemctl restart darked-sharedserver.service"
echo ""
print_info "Backup of old service files: $BACKUP_DIR"
echo ""

