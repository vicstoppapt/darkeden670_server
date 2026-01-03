#!/bin/bash

###############################################################################
# DarkEden v670 - Database Verification Script
#
# This script verifies that the database is properly configured and accessible.
#
# Usage:
#   ./verify_database.sh [options]
#
# Options:
#   --db-password=PASSWORD    Password for elcastle user (default: elca005)
#   --help                     Show this help message
#
###############################################################################

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default values
DB_PASSWORD="elca005"
DB_HOST="127.0.0.1"
DB_PORT="3306"

# Parse command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --db-password=*)
            DB_PASSWORD="${1#*=}"
            shift
            ;;
        --help)
            echo "DarkEden v670 Database Verification Script"
            echo ""
            echo "Usage: $0 [options]"
            echo ""
            echo "Options:"
            echo "  --db-password=PASSWORD    Password for elcastle user (default: elca005)"
            echo "  --help                     Show this help message"
            exit 0
            ;;
        *)
            echo -e "${RED}Unknown option: $1${NC}"
            echo "Use --help for usage information"
            exit 1
            ;;
    esac
done

# Function to print colored output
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

# Function to test MySQL connection
test_connection() {
    local db_name=$1
    print_info "Testing connection to $db_name database..."
    
    if mysql -h "$DB_HOST" -P "$DB_PORT" -u elcastle -p"$DB_PASSWORD" "$db_name" -e "SELECT 1;" > /dev/null 2>&1; then
        print_success "Connected to $db_name database"
        return 0
    else
        print_error "Failed to connect to $db_name database"
        return 1
    fi
}

# Function to count tables
count_tables() {
    local db_name=$1
    local count=$(mysql -h "$DB_HOST" -P "$DB_PORT" -u elcastle -p"$DB_PASSWORD" "$db_name" -e "SHOW TABLES;" 2>/dev/null | wc -l)
    # Subtract 1 for header row
    echo $((count - 1))
}

# Function to check specific tables
check_table() {
    local db_name=$1
    local table_name=$2
    
    if mysql -h "$DB_HOST" -P "$DB_PORT" -u elcastle -p"$DB_PASSWORD" "$db_name" -e "DESCRIBE $table_name;" > /dev/null 2>&1; then
        return 0
    else
        return 1
    fi
}

# Function to verify DARKEDEN database
verify_darkeden() {
    print_info "Verifying DARKEDEN database..."
    
    if ! test_connection "DARKEDEN"; then
        return 1
    fi
    
    local table_count=$(count_tables "DARKEDEN")
    print_info "Found $table_count tables in DARKEDEN database"
    
    if [ "$table_count" -lt 50 ]; then
        print_warning "DARKEDEN database has fewer tables than expected (expected 200+)"
        print_warning "Schema may not be fully imported"
    else
        print_success "DARKEDEN database has sufficient tables"
    fi
    
    # Check for some key tables
    print_info "Checking for key tables..."
    local key_tables=("PC" "Item" "Guild" "Quest")
    local found=0
    
    for table in "${key_tables[@]}"; do
        if check_table "DARKEDEN" "$table"; then
            print_success "  ✓ Table '$table' exists"
            ((found++))
        else
            print_warning "  ✗ Table '$table' not found"
        fi
    done
    
    if [ "$found" -eq "${#key_tables[@]}" ]; then
        print_success "All key tables found in DARKEDEN"
        return 0
    else
        print_warning "Some key tables are missing"
        return 0
    fi
}

# Function to verify USERINFO database
verify_userinfo() {
    print_info "Verifying USERINFO database..."
    
    if ! test_connection "USERINFO"; then
        return 1
    fi
    
    local table_count=$(count_tables "USERINFO")
    print_info "Found $table_count tables in USERINFO database"
    
    # Check for expected tables
    print_info "Checking for expected tables..."
    local expected_tables=("LoginData" "LoginPlayerData" "LogoutPlayerData" "UserStat" "UserStatus")
    local found=0
    
    for table in "${expected_tables[@]}"; do
        if check_table "USERINFO" "$table"; then
            print_success "  ✓ Table '$table' exists"
            ((found++))
        else
            print_warning "  ✗ Table '$table' not found"
        fi
    done
    
    if [ "$found" -eq "${#expected_tables[@]}" ]; then
        print_success "All expected tables found in USERINFO"
        return 0
    else
        print_warning "Some expected tables are missing"
        return 0
    fi
}

# Function to check SQL mode
check_sql_mode() {
    print_info "Checking SQL mode configuration..."
    
    local sql_mode=$(mysql -h "$DB_HOST" -P "$DB_PORT" -u elcastle -p"$DB_PASSWORD" -e "SELECT @@sql_mode;" 2>/dev/null | tail -n 1)
    
    if echo "$sql_mode" | grep -q "NO_ZERO_DATE"; then
        print_warning "SQL mode includes NO_ZERO_DATE (may cause issues with DarkEden)"
    else
        print_success "SQL mode is compatible with DarkEden"
    fi
    
    print_info "Current SQL mode: $sql_mode"
}

# Function to test server configuration compatibility
test_server_config() {
    print_info "Testing server configuration compatibility..."
    
    # Check if config files exist
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    MODERNIZATION_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
    SERVER_DIR="$(cd "$MODERNIZATION_DIR/.." && pwd)"
    local config_files=(
        "$SERVER_DIR/dev-workstation/conf/gameserver.conf"
        "$SERVER_DIR/dev-workstation/conf/loginserver.conf"
        "$SERVER_DIR/dev-workstation/conf/sharedserver.conf"
    )
    
    for config_file in "${config_files[@]}"; do
        if [ -f "$config_file" ]; then
            print_info "Checking $config_file..."
            
            # Extract DB settings from config
            local db_host=$(grep "^DB_HOST" "$config_file" | cut -d: -f2 | tr -d ' ')
            local db_db=$(grep "^DB_DB" "$config_file" | cut -d: -f2 | tr -d ' ')
            local db_user=$(grep "^DB_USER" "$config_file" | cut -d: -f2 | tr -d ' ')
            local db_password=$(grep "^DB_PASSWORD" "$config_file" | cut -d: -f2 | tr -d ' ')
            
            if [ "$db_host" = "$DB_HOST" ] && [ "$db_user" = "elcastle" ]; then
                print_success "  ✓ $config_file matches database configuration"
            else
                print_warning "  ✗ $config_file may not match database configuration"
                print_info "     Expected: DB_HOST=$DB_HOST, DB_USER=elcastle"
                print_info "     Found: DB_HOST=$db_host, DB_USER=$db_user"
            fi
        else
            print_warning "Config file not found: $config_file"
        fi
    done
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  DarkEden v670 Database Verification"
    echo "=========================================="
    echo ""
    
    local errors=0
    
    # Verify DARKEDEN
    if ! verify_darkeden; then
        ((errors++))
    fi
    
    echo ""
    
    # Verify USERINFO
    if ! verify_userinfo; then
        ((errors++))
    fi
    
    echo ""
    
    # Check SQL mode
    check_sql_mode
    
    echo ""
    
    # Test server config
    test_server_config
    
    echo ""
    echo "=========================================="
    
    if [ $errors -eq 0 ]; then
        print_success "Database verification completed successfully!"
        echo "=========================================="
        echo ""
        echo "Your database is ready for the DarkEden server!"
        echo ""
        return 0
    else
        print_error "Database verification found $errors issue(s)"
        echo "=========================================="
        echo ""
        echo "Please review the errors above and fix them before starting the server."
        echo "See docs/database/DATABASE_SETUP.md for troubleshooting help."
        echo ""
        return 1
    fi
}

# Run main function
main

