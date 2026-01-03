#!/bin/bash

# Script to find and fix malformed lines in config files
# This fixes lines that start with ':' or have other parsing issues

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# Go up: scripts -> modernization -> server
SERVER_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
PROD_CONF_DIR="$SERVER_DIR/prod-environment/darkeden/vs/conf"
DEV_CONF_DIR="$SERVER_DIR/dev-workstation/conf"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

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

fix_config_file() {
    local config_file="$1"
    local backup_file="${config_file}.backup_$(date +%Y%m%d_%H%M%S)"
    
    if [ ! -f "$config_file" ]; then
        print_warning "Config file not found: $config_file"
        return 1
    fi
    
    print_info "Checking: $config_file"
    
    # Create backup
    cp "$config_file" "$backup_file"
    print_info "Backup created: $backup_file"
    
    # Create temp file
    local temp_file="${config_file}.tmp"
    > "$temp_file"
    
    local line_num=0
    local fixed_count=0
    local skipped_count=0
    
    while IFS= read -r line || [ -n "$line" ]; do
        ((line_num++))
        
        # Skip empty lines and comments
        if [[ -z "$line" || "$line" =~ ^[[:space:]]*# ]]; then
            echo "$line" >> "$temp_file"
            continue
        fi
        
        # Check for lines that start with ':' (separator at position 0)
        if [[ "$line" =~ ^[[:space:]]*: ]]; then
            print_warning "Line $line_num: Skipping line starting with ':' - $line"
            ((skipped_count++))
            continue
        fi
        
        # Check for lines that are just ':' or whitespace + ':'
        if [[ "$line" =~ ^[[:space:]]*:[[:space:]]*$ ]]; then
            print_warning "Line $line_num: Skipping line that is just ':' - $line"
            ((skipped_count++))
            continue
        fi
        
        # Check for lines without a key (just ': value')
        if [[ "$line" =~ ^[[:space:]]*:[[:space:]]+ ]]; then
            print_warning "Line $line_num: Skipping line without key (starts with ':') - $line"
            ((skipped_count++))
            continue
        fi
        
        # Check for lines that are too short (less than 3 chars: "x :")
        if [ ${#line} -lt 3 ]; then
            print_warning "Line $line_num: Skipping very short line - $line"
            ((skipped_count++))
            continue
        fi
        
        # Line looks OK, keep it
        echo "$line" >> "$temp_file"
        
    done < "$config_file"
    
    # Replace original with fixed version
    mv "$temp_file" "$config_file"
    
    if [ $skipped_count -gt 0 ]; then
        print_warning "Fixed $config_file: Skipped $skipped_count malformed line(s)"
    else
        print_success "No issues found in $config_file"
    fi
    
    return 0
}

echo "=========================================="
echo "Config File Fixer"
echo "=========================================="
echo ""

# Fix production config files
if [ -d "$PROD_CONF_DIR" ]; then
    print_info "Fixing production config files..."
    echo ""
    
    for config in loginserver.conf sharedserver.conf gameserver.conf; do
        if [ -f "$PROD_CONF_DIR/$config" ]; then
            fix_config_file "$PROD_CONF_DIR/$config"
            echo ""
        fi
    done
else
    print_warning "Production config directory not found: $PROD_CONF_DIR"
fi

# Fix dev config files
if [ -d "$DEV_CONF_DIR" ]; then
    print_info "Fixing dev config files..."
    echo ""
    
    for config in loginserver.conf sharedserver.conf gameserver.conf; do
        if [ -f "$DEV_CONF_DIR/$config" ]; then
            fix_config_file "$DEV_CONF_DIR/$config"
            echo ""
        fi
    done
else
    print_warning "Dev config directory not found: $DEV_CONF_DIR"
fi

echo "=========================================="
print_success "Config file fixing complete!"
echo "=========================================="
echo ""
echo "Backup files created with timestamp in config directories."
echo "You can restore from backups if needed."

