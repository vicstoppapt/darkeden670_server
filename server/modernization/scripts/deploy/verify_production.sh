#!/bin/bash
# Verify production deployment
# Checks that all required files are present and correct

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

# Check binaries
check_binaries() {
    print_info "Checking binaries..."
    
    local errors=0
    
    if [ -f "$PROD_DIR/bin/gameserver" ]; then
        local size=$(stat -f%z "$PROD_DIR/bin/gameserver" 2>/dev/null || stat -c%s "$PROD_DIR/bin/gameserver" 2>/dev/null || echo 0)
        if [ -x "$PROD_DIR/bin/gameserver" ]; then
            print_success "  gameserver: $size bytes (executable)"
        else
            print_warning "  gameserver: $size bytes (NOT executable)"
            errors=1
        fi
    else
        print_error "  gameserver: NOT FOUND"
        errors=1
    fi
    
    if [ -f "$PROD_DIR/bin/loginserver" ]; then
        local size=$(stat -f%z "$PROD_DIR/bin/loginserver" 2>/dev/null || stat -c%s "$PROD_DIR/bin/loginserver" 2>/dev/null || echo 0)
        if [ -x "$PROD_DIR/bin/loginserver" ]; then
            print_success "  loginserver: $size bytes (executable)"
        else
            print_warning "  loginserver: $size bytes (NOT executable)"
            errors=1
        fi
    else
        print_error "  loginserver: NOT FOUND"
        errors=1
    fi
    
    if [ -f "$PROD_DIR/bin/sharedserver" ]; then
        local size=$(stat -f%z "$PROD_DIR/bin/sharedserver" 2>/dev/null || stat -c%s "$PROD_DIR/bin/sharedserver" 2>/dev/null || echo 0)
        if [ -x "$PROD_DIR/bin/sharedserver" ]; then
            print_success "  sharedserver: $size bytes (executable)"
        else
            print_warning "  sharedserver: $size bytes (NOT executable)"
            errors=1
        fi
    else
        print_error "  sharedserver: NOT FOUND"
        errors=1
    fi
    
    return $errors
}

# Check configuration files
check_configs() {
    print_info "Checking configuration files..."
    
    local errors=0
    
    if [ -f "$PROD_DIR/conf/gameserver.conf" ]; then
        print_success "  gameserver.conf: Found"
    else
        print_error "  gameserver.conf: NOT FOUND"
        errors=1
    fi
    
    if [ -f "$PROD_DIR/conf/loginserver.conf" ]; then
        print_success "  loginserver.conf: Found"
    else
        print_error "  loginserver.conf: NOT FOUND"
        errors=1
    fi
    
    if [ -f "$PROD_DIR/conf/sharedserver.conf" ]; then
        print_success "  sharedserver.conf: Found"
    else
        print_error "  sharedserver.conf: NOT FOUND"
        errors=1
    fi
    
    return $errors
}

# Check wrapper scripts
check_wrappers() {
    print_info "Checking wrapper scripts..."
    
    local errors=0
    
    if [ -f "$PROD_DIR/bin/1" ]; then
        if [ -x "$PROD_DIR/bin/1" ]; then
            print_success "  wrapper 1: Found (executable)"
        else
            print_warning "  wrapper 1: Found (NOT executable)"
            errors=1
        fi
    else
        print_error "  wrapper 1: NOT FOUND"
        errors=1
    fi
    
    if [ -f "$PROD_DIR/bin/2" ]; then
        if [ -x "$PROD_DIR/bin/2" ]; then
            print_success "  wrapper 2: Found (executable)"
        else
            print_warning "  wrapper 2: Found (NOT executable)"
            errors=1
        fi
    else
        print_error "  wrapper 2: NOT FOUND"
        errors=1
    fi
    
    if [ -f "$PROD_DIR/bin/3" ]; then
        if [ -x "$PROD_DIR/bin/3" ]; then
            print_success "  wrapper 3: Found (executable)"
        else
            print_warning "  wrapper 3: Found (NOT executable)"
            errors=1
        fi
    else
        print_error "  wrapper 3: NOT FOUND"
        errors=1
    fi
    
    return $errors
}

# Check directories
check_directories() {
    print_info "Checking directory structure..."
    
    local errors=0
    
    if [ -d "$PROD_DIR/bin" ]; then
        print_success "  bin/: Found"
    else
        print_error "  bin/: NOT FOUND"
        errors=1
    fi
    
    if [ -d "$PROD_DIR/conf" ]; then
        print_success "  conf/: Found"
    else
        print_error "  conf/: NOT FOUND"
        errors=1
    fi
    
    if [ -d "$PROD_DIR/data" ]; then
        print_success "  data/: Found"
    else
        print_error "  data/: NOT FOUND"
        errors=1
    fi
    
    if [ -d "$PROD_DIR/lib" ]; then
        print_success "  lib/: Found"
    else
        print_error "  lib/: NOT FOUND"
        errors=1
    fi
    
    if [ -d "$PROD_DIR/script" ]; then
        print_success "  script/: Found"
    else
        print_error "  script/: NOT FOUND"
        errors=1
    fi
    
    return $errors
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  Verify Production Deployment"
    echo "  DarkEden v670 Server"
    echo "=========================================="
    echo ""
    
    if [ ! -d "$PROD_DIR" ]; then
        print_error "Production directory not found: $PROD_DIR"
        exit 1
    fi
    
    local total_errors=0
    
    # Check all components
    if ! check_directories; then
        ((total_errors++))
    fi
    
    echo ""
    if ! check_binaries; then
        ((total_errors++))
    fi
    
    echo ""
    if ! check_configs; then
        ((total_errors++))
    fi
    
    echo ""
    if ! check_wrappers; then
        ((total_errors++))
    fi
    
    echo ""
    echo "=========================================="
    
    if [ $total_errors -eq 0 ]; then
        print_success "Production deployment verified successfully!"
        echo "=========================================="
        echo ""
        echo "All required files are present and correct."
        echo ""
        return 0
    else
        print_error "Production deployment verification found $total_errors issue(s)"
        echo "=========================================="
        echo ""
        echo "Please review the errors above and fix them."
        echo ""
        return 1
    fi
}

# Run main function
main

