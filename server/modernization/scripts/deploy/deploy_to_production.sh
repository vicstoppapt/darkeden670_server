#!/bin/bash
# Deploy modernized server to production environment
# This script copies binaries and necessary files from dev-workstation to prod-environment
# while preserving the existing production structure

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

# Check if dev-workstation binaries exist
check_dev_binaries() {
    print_info "Checking development binaries..."
    
    local missing=0
    
    if [ ! -f "$DEV_DIR/bin/gameserver" ]; then
        print_error "gameserver not found in $DEV_DIR/bin/"
        missing=1
    fi
    
    if [ ! -f "$DEV_DIR/bin/loginserver" ]; then
        print_error "loginserver not found in $DEV_DIR/bin/"
        missing=1
    fi
    
    if [ ! -f "$DEV_DIR/bin/sharedserver" ]; then
        print_error "sharedserver not found in $DEV_DIR/bin/"
        missing=1
    fi
    
    if [ $missing -eq 1 ]; then
        print_error "Please build the server first:"
        print_info "  cd $DEV_DIR && ./scripts/build/build.sh all"
        return 1
    fi
    
    print_success "All binaries found"
    return 0
}

# Create backup of production binaries
create_backup() {
    print_info "Creating backup of production binaries..."
    
    local backup_dir="$PROD_DIR/bin/backup_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$backup_dir"
    
    if [ -f "$PROD_DIR/bin/gameserver" ]; then
        cp "$PROD_DIR/bin/gameserver" "$backup_dir/gameserver"
        print_info "  Backed up gameserver"
    fi
    
    if [ -f "$PROD_DIR/bin/loginserver" ]; then
        cp "$PROD_DIR/bin/loginserver" "$backup_dir/loginserver"
        print_info "  Backed up loginserver"
    fi
    
    if [ -f "$PROD_DIR/bin/sharedserver" ]; then
        cp "$PROD_DIR/bin/sharedserver" "$backup_dir/sharedserver"
        print_info "  Backed up sharedserver"
    fi
    
    print_success "Backup created in $backup_dir"
}

# Deploy binaries
deploy_binaries() {
    print_info "Deploying binaries to production..."
    
    # Copy binaries
    cp "$DEV_DIR/bin/gameserver" "$PROD_DIR/bin/gameserver"
    print_success "  Deployed gameserver"
    
    cp "$DEV_DIR/bin/loginserver" "$PROD_DIR/bin/loginserver"
    print_success "  Deployed loginserver"
    
    cp "$DEV_DIR/bin/sharedserver" "$PROD_DIR/bin/sharedserver"
    print_success "  Deployed sharedserver"
    
    # Make sure binaries are executable
    chmod +x "$PROD_DIR/bin/gameserver"
    chmod +x "$PROD_DIR/bin/loginserver"
    chmod +x "$PROD_DIR/bin/sharedserver"
    
    print_success "All binaries deployed and made executable"
}

# Verify deployment
verify_deployment() {
    print_info "Verifying deployment..."
    
    local errors=0
    
    if [ ! -f "$PROD_DIR/bin/gameserver" ]; then
        print_error "gameserver not found in production"
        errors=1
    else
        local size=$(stat -f%z "$PROD_DIR/bin/gameserver" 2>/dev/null || stat -c%s "$PROD_DIR/bin/gameserver" 2>/dev/null || echo 0)
        print_info "  gameserver: $size bytes"
    fi
    
    if [ ! -f "$PROD_DIR/bin/loginserver" ]; then
        print_error "loginserver not found in production"
        errors=1
    else
        local size=$(stat -f%z "$PROD_DIR/bin/loginserver" 2>/dev/null || stat -c%s "$PROD_DIR/bin/loginserver" 2>/dev/null || echo 0)
        print_info "  loginserver: $size bytes"
    fi
    
    if [ ! -f "$PROD_DIR/bin/sharedserver" ]; then
        print_error "sharedserver not found in production"
        errors=1
    else
        local size=$(stat -f%z "$PROD_DIR/bin/sharedserver" 2>/dev/null || stat -c%s "$PROD_DIR/bin/sharedserver" 2>/dev/null || echo 0)
        print_info "  sharedserver: $size bytes"
    fi
    
    if [ $errors -eq 0 ]; then
        print_success "Deployment verified successfully"
        return 0
    else
        print_error "Deployment verification failed"
        return 1
    fi
}

# Show deployment summary
show_summary() {
    echo ""
    echo "=========================================="
    print_success "Deployment Complete!"
    echo "=========================================="
    echo ""
    echo "Production binaries updated:"
    echo "  - $PROD_DIR/bin/gameserver"
    echo "  - $PROD_DIR/bin/loginserver"
    echo "  - $PROD_DIR/bin/sharedserver"
    echo ""
    echo "Next steps:"
    echo "  1. Review production configuration files in $PROD_DIR/conf/"
    echo "  2. Stop current production servers:"
    echo "     cd $PROD_DIR && ./stop"
    echo "  3. Start production servers:"
    echo "     cd $PROD_DIR && ./start"
    echo ""
    print_warning "Note: Configuration files were NOT updated."
    print_warning "      Review $PROD_DIR/conf/ to ensure settings are correct."
    echo ""
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  Deploy to Production Environment"
    echo "  DarkEden v670 Server"
    echo "=========================================="
    echo ""
    
    # Check if production directory exists
    if [ ! -d "$PROD_DIR" ]; then
        print_error "Production directory not found: $PROD_DIR"
        exit 1
    fi
    
    # Check if dev-workstation directory exists
    if [ ! -d "$DEV_DIR" ]; then
        print_error "Development directory not found: $DEV_DIR"
        exit 1
    fi
    
    # Check binaries exist
    if ! check_dev_binaries; then
        exit 1
    fi
    
    # Confirm deployment
    print_warning "This will replace production binaries with development binaries."
    print_warning "A backup will be created automatically."
    echo ""
    read -p "Continue with deployment? (yes/no): " confirm
    
    if [ "$confirm" != "yes" ]; then
        print_info "Deployment cancelled"
        exit 0
    fi
    
    # Create backup
    create_backup
    
    # Deploy binaries
    deploy_binaries
    
    # Verify deployment
    if ! verify_deployment; then
        print_error "Deployment verification failed!"
        exit 1
    fi
    
    # Show summary
    show_summary
}

# Run main function
main

