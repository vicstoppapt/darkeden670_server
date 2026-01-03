#!/bin/bash
# Prepare production environment for local testing
# Updates IP addresses from production IPs to localhost (127.0.0.1)
# Creates backup before making changes

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODERNIZATION_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SERVER_DIR="$(cd "$MODERNIZATION_DIR/.." && pwd)"
PROD_DIR="$SERVER_DIR/prod-environment/darkeden/vs"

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

# Backup configs
backup_configs() {
    print_info "Creating backup of configuration files..."
    
    local backup_dir="$PROD_DIR/conf/backup_local_test_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$backup_dir"
    
    if [ -f "$PROD_DIR/conf/gameserver.conf" ]; then
        cp "$PROD_DIR/conf/gameserver.conf" "$backup_dir/gameserver.conf"
    fi
    
    if [ -f "$PROD_DIR/conf/loginserver.conf" ]; then
        cp "$PROD_DIR/conf/loginserver.conf" "$backup_dir/loginserver.conf"
    fi
    
    if [ -f "$PROD_DIR/conf/sharedserver.conf" ]; then
        cp "$PROD_DIR/conf/sharedserver.conf" "$backup_dir/sharedserver.conf"
    fi
    
    print_success "Backup created in $backup_dir"
}

# Update gameserver.conf for local testing
update_gameserver_conf() {
    print_info "Updating gameserver.conf for local testing..."
    
    local conf_file="$PROD_DIR/conf/gameserver.conf"
    
    if [ ! -f "$conf_file" ]; then
        print_error "gameserver.conf not found"
        return 1
    fi
    
    # Replace production IPs with localhost
    sed -i 's/LoginServerIP: 192\.168\.0\.19/LoginServerIP: 127.0.0.1/g' "$conf_file"
    sed -i 's/LoginServerIP2: 192\.168\.0\.19/LoginServerIP2: 127.0.0.1/g' "$conf_file"
    sed -i 's/BillingServerIP : 192\.168\.0\.19/BillingServerIP : 127.0.0.1/g' "$conf_file"
    sed -i 's/DB_HOST : 192\.168\.0\.19/DB_HOST : 127.0.0.1/g' "$conf_file"
    sed -i 's/UI_DB_HOST : 192\.168\.0\.19/UI_DB_HOST : 127.0.0.1/g' "$conf_file"
    sed -i 's/SMS_DB_HOST : 192\.168\.0\.19/SMS_DB_HOST : 127.0.0.1/g' "$conf_file"
    sed -i 's/LogServerIP : 192\.168\.0\.19/LogServerIP : 127.0.0.1/g' "$conf_file"
    
    print_success "gameserver.conf updated"
}

# Update loginserver.conf for local testing
update_loginserver_conf() {
    print_info "Updating loginserver.conf for local testing..."
    
    local conf_file="$PROD_DIR/conf/loginserver.conf"
    
    if [ ! -f "$conf_file" ]; then
        print_error "loginserver.conf not found"
        return 1
    fi
    
    # Replace production IPs with localhost
    sed -i 's/BillingServerIP : 192\.168\.0\.19/BillingServerIP : 127.0.0.1/g' "$conf_file"
    sed -i 's/DB_HOST : 192\.168\.0\.19/DB_HOST : 127.0.0.1/g' "$conf_file"
    sed -i 's/UI_DB_HOST : 192\.168\.0\.19/UI_DB_HOST : 127.0.0.1/g' "$conf_file"
    sed -i 's/ChinaBillingServerIP : 192\.168\.0\.19/ChinaBillingServerIP : 127.0.0.1/g' "$conf_file"
    sed -i 's/LogServerIP : 192\.168\.0\.19/LogServerIP : 127.0.0.1/g' "$conf_file"
    
    print_success "loginserver.conf updated"
}

# Update sharedserver.conf for local testing
update_sharedserver_conf() {
    print_info "Updating sharedserver.conf for local testing..."
    
    local conf_file="$PROD_DIR/conf/sharedserver.conf"
    
    if [ ! -f "$conf_file" ]; then
        print_error "sharedserver.conf not found"
        return 1
    fi
    
    # Replace production IPs with localhost
    sed -i 's/DB_HOST : 192\.168\.0\.19/DB_HOST : 127.0.0.1/g' "$conf_file"
    sed -i 's/UI_DB_HOST : 192\.168\.0\.19/UI_DB_HOST : 127.0.0.1/g' "$conf_file"
    sed -i 's/DIST_DB_HOST : 192\.168\.0\.19/DIST_DB_HOST : 127.0.0.1/g' "$conf_file"
    sed -i 's/LogServerIP : 192\.168\.0\.19/LogServerIP : 127.0.0.1/g' "$conf_file"
    
    print_success "sharedserver.conf updated"
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  Prepare Production for Local Testing"
    echo "  DarkEden v670 Server"
    echo "=========================================="
    echo ""
    
    if [ ! -d "$PROD_DIR" ]; then
        print_error "Production directory not found: $PROD_DIR"
        exit 1
    fi
    
    print_warning "This will update production configs to use localhost (127.0.0.1)"
    print_warning "for local testing. A backup will be created."
    echo ""
    read -p "Continue? (yes/no): " confirm
    
    if [ "$confirm" != "yes" ]; then
        print_info "Operation cancelled"
        exit 0
    fi
    
    # Backup
    backup_configs
    
    # Update configs
    update_gameserver_conf
    update_loginserver_conf
    update_sharedserver_conf
    
    echo ""
    echo "=========================================="
    print_success "Configuration updated for local testing!"
    echo "=========================================="
    echo ""
    print_info "All IP addresses changed from 192.168.0.19 to 127.0.0.1"
    print_info "Backup created in conf/backup_local_test_*/"
    echo ""
    print_warning "Note: HomePath remains as /home/darkeden/vs (production path)"
    print_warning "      This is correct for production deployment."
    echo ""
}

# Run main function
main

