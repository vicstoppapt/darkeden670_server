#!/bin/bash
# Prepare server configuration for external access from outside WSL
# This script updates server configs to use the WSL IP address instead of 127.0.0.1

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SERVER_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
PROD_CONF_DIR="$SERVER_DIR/prod-environment/darkeden/vs/conf"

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

# Get WSL IP address
get_wsl_ip() {
    # Try multiple methods to get WSL IP
    local wsl_ip=""
    
    # Method 1: ip addr show eth0
    wsl_ip=$(ip addr show eth0 2>/dev/null | grep "inet " | awk '{print $2}' | cut -d/ -f1 | head -1)
    
    # Method 2: hostname -I
    if [ -z "$wsl_ip" ]; then
        wsl_ip=$(hostname -I | awk '{print $1}')
    fi
    
    # Method 3: ip route
    if [ -z "$wsl_ip" ]; then
        wsl_ip=$(ip route get 1.1.1.1 2>/dev/null | awk '{print $7}' | head -1)
    fi
    
    echo "$wsl_ip"
}

# Update config file
update_config_file() {
    local file_path="$1"
    local old_ip="$2"
    local new_ip="$3"
    local description="$4"
    
    if [ ! -f "$file_path" ]; then
        print_warning "Config file not found: $file_path"
        return 1
    fi
    
    print_info "Updating $description..."
    
    # Create backup
    local timestamp=$(date +"%Y%m%d_%H%M%S")
    local backup_dir="$PROD_CONF_DIR/backup_external_access_$timestamp"
    mkdir -p "$backup_dir"
    cp "$file_path" "$backup_dir/$(basename "$file_path")"
    print_info "  Backup created: $backup_dir/$(basename "$file_path")"
    
    # Update IP addresses (but keep DB_HOST as 127.0.0.1 since DB is in WSL)
    sed -i "s|^LoginServerIP: $old_ip|LoginServerIP: $new_ip|g" "$file_path"
    sed -i "s|^LoginServerIP2: $old_ip|LoginServerIP2: $new_ip|g" "$file_path"
    sed -i "s|^SharedServerIP: $old_ip|SharedServerIP: $new_ip|g" "$file_path"
    sed -i "s|^BillingServerIP: $old_ip|BillingServerIP: $new_ip|g" "$file_path"
    sed -i "s|^LogServerIP: $old_ip|LogServerIP: $new_ip|g" "$file_path"
    sed -i "s|^ChinaBillingServerIP: $old_ip|ChinaBillingServerIP: $new_ip|g" "$file_path"
    
    # Note: We keep DB_HOST as 127.0.0.1 since MySQL is running in WSL
    # Note: We keep HomePath and DataPath as-is
    
    print_success "  Updated $description"
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  Prepare Server for External Access"
    echo "  DarkEden v670 Server"
    echo "=========================================="
    echo ""
    
    # Check if production directory exists
    if [ ! -d "$PROD_CONF_DIR" ]; then
        print_error "Production config directory not found: $PROD_CONF_DIR"
        exit 1
    fi
    
    # Get WSL IP
    print_info "Detecting WSL IP address..."
    WSL_IP=$(get_wsl_ip)
    
    if [ -z "$WSL_IP" ]; then
        print_error "Could not detect WSL IP address"
        print_info "Please provide your WSL IP address manually:"
        read -p "WSL IP address: " WSL_IP
    else
        print_success "Detected WSL IP: $WSL_IP"
    fi
    
    # Confirm
    echo ""
    print_warning "This will update server configs to use WSL IP: $WSL_IP"
    print_warning "This allows connections from outside WSL (Windows, other machines on network)"
    print_info "Backups will be created automatically"
    echo ""
    read -p "Continue? (yes/no): " confirm
    
    if [ "$confirm" != "yes" ]; then
        print_info "Operation cancelled"
        exit 0
    fi
    
    # Update config files
    update_config_file "$PROD_CONF_DIR/gameserver.conf" "127.0.0.1" "$WSL_IP" "gameserver.conf"
    update_config_file "$PROD_CONF_DIR/loginserver.conf" "127.0.0.1" "$WSL_IP" "loginserver.conf"
    update_config_file "$PROD_CONF_DIR/sharedserver.conf" "127.0.0.1" "$WSL_IP" "sharedserver.conf"
    
    echo ""
    echo "=========================================="
    print_success "Configuration Updated!"
    echo "=========================================="
    echo ""
    echo "Server IPs updated to: $WSL_IP"
    echo ""
    echo "IMPORTANT: The server must bind to 0.0.0.0 (all interfaces) to accept external connections."
    echo "If the server code binds to 127.0.0.1, you'll need to modify the source code."
    echo ""
    echo "Next steps:"
    echo "  1. Restart the servers to apply changes"
    echo "  2. Configure Windows Firewall to allow ports: 9999, 9998, 9997, 9977"
    echo "  3. Update client to connect to: $WSL_IP:9999"
    echo ""
    echo "To restore localhost configs, check backups in:"
    echo "  $PROD_CONF_DIR/backup_external_access_*/"
    echo ""
}

# Run main function
main

