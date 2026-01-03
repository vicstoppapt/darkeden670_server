#!/bin/bash
# Update production configuration files from development
# This script updates config files while preserving production-specific settings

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
DEV_DIR="$SERVER_DIR/dev-workstation"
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

# Backup production configs
backup_configs() {
    print_info "Creating backup of production configuration files..."
    
    local backup_dir="$PROD_DIR/conf/backup_$(date +%Y%m%d_%H%M%S)"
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

# Show differences
show_diff() {
    local config=$1
    local dev_file="$DEV_DIR/conf/$config"
    local prod_file="$PROD_DIR/conf/$config"
    
    if [ ! -f "$dev_file" ]; then
        print_warning "Development config not found: $dev_file"
        return
    fi
    
    if [ ! -f "$prod_file" ]; then
        print_warning "Production config not found: $prod_file"
        return
    fi
    
    print_info "Differences in $config:"
    diff -u "$prod_file" "$dev_file" || true
    echo ""
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  Update Production Configuration Files"
    echo "  DarkEden v670 Server"
    echo "=========================================="
    echo ""
    
    # Check directories
    if [ ! -d "$PROD_DIR" ]; then
        print_error "Production directory not found: $PROD_DIR"
        exit 1
    fi
    
    if [ ! -d "$DEV_DIR" ]; then
        print_error "Development directory not found: $DEV_DIR"
        exit 1
    fi
    
    # Show differences
    print_info "Showing differences between dev and prod configs..."
    echo ""
    show_diff "gameserver.conf"
    show_diff "loginserver.conf"
    show_diff "sharedserver.conf"
    
    # Backup
    backup_configs
    
    # Warning
    print_warning "WARNING: Production configs may have different settings!"
    print_warning "This script will show differences but will NOT automatically update."
    print_warning "Please manually review and update configs as needed."
    echo ""
    print_info "Production configs are in: $PROD_DIR/conf/"
    print_info "Development configs are in: $DEV_DIR/conf/"
    echo ""
}

# Run main function
main

