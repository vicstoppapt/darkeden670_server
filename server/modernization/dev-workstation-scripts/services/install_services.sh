#!/bin/bash
# Install and enable DarkEden systemd services
# Usage: sudo ./install_services.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SERVICES_DIR="$SCRIPT_DIR"
SYSTEMD_DIR="/etc/systemd/system"

echo "=========================================="
echo "Installing DarkEden Systemd Services"
echo "=========================================="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "ERROR: This script must be run as root (use sudo)"
    exit 1
fi

# Check if service files exist
if [ ! -f "$SERVICES_DIR/darked-loginserver.service" ]; then
    echo "ERROR: Service file not found: $SERVICES_DIR/darked-loginserver.service"
    exit 1
fi

if [ ! -f "$SERVICES_DIR/darked-sharedserver.service" ]; then
    echo "ERROR: Service file not found: $SERVICES_DIR/darked-sharedserver.service"
    exit 1
fi

# Check if binaries exist
if [ ! -f "$PROJECT_ROOT/bin/loginserver" ]; then
    echo "ERROR: loginserver binary not found: $PROJECT_ROOT/bin/loginserver"
    echo "Please build loginserver first: ./scripts/build/build_loginserver.sh"
    exit 1
fi

if [ ! -f "$PROJECT_ROOT/bin/sharedserver" ]; then
    echo "ERROR: sharedserver binary not found: $PROJECT_ROOT/bin/sharedserver"
    echo "Please build sharedserver first: ./scripts/build/build_sharedserver.sh"
    exit 1
fi

# Make binaries executable
echo "Making binaries executable..."
chmod +x "$PROJECT_ROOT/bin/loginserver"
chmod +x "$PROJECT_ROOT/bin/sharedserver"

# Copy service files
echo "Copying service files to $SYSTEMD_DIR..."
cp "$SERVICES_DIR/darked-loginserver.service" "$SYSTEMD_DIR/"
cp "$SERVICES_DIR/darked-sharedserver.service" "$SYSTEMD_DIR/"

# Reload systemd
echo "Reloading systemd daemon..."
systemctl daemon-reload

# Enable services (optional - to start on boot)
read -p "Enable services to start on boot? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Enabling services..."
    systemctl enable darked-loginserver.service
    systemctl enable darked-sharedserver.service
    echo "Services enabled to start on boot"
else
    echo "Services NOT enabled for boot (you can enable later with: systemctl enable darked-loginserver.service)"
fi

echo ""
echo "=========================================="
echo "Services installed successfully!"
echo "=========================================="
echo ""
echo "To start services:"
echo "  sudo systemctl start darked-loginserver.service"
echo "  sudo systemctl start darked-sharedserver.service"
echo ""
echo "To check status:"
echo "  sudo systemctl status darked-loginserver.service"
echo "  sudo systemctl status darked-sharedserver.service"
echo ""
echo "To view logs:"
echo "  sudo journalctl -u darked-loginserver.service -f"
echo "  sudo journalctl -u darked-sharedserver.service -f"
echo ""
echo "To stop services:"
echo "  sudo systemctl stop darked-sharedserver.service"
echo "  sudo systemctl stop darked-loginserver.service"
echo ""

