#!/bin/bash

###############################################################################
# DarkEden v670 - Database Setup Script
#
# This script sets up the MySQL/MariaDB database for DarkEden v670 server.
# It creates the databases, user, sets SQL mode, and imports the schema.
#
# Usage:
#   ./database_setup.sh [options]
#
# Options:
#   --root-password=PASSWORD    MySQL root password (will prompt if not provided)
#   --db-password=PASSWORD       Password for elcastle user (default: elca005)
#   --skip-import                Skip importing SQL schema files
#   --help                       Show this help message
#
###############################################################################

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default values
ROOT_PASSWORD=""
DB_PASSWORD="elca005"
SKIP_IMPORT=false
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODERNIZATION_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SERVER_DIR="$(cd "$MODERNIZATION_DIR/.." && pwd)"
INITDB_DIR="$MODERNIZATION_DIR/initdb"

# Parse command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --root-password=*)
            ROOT_PASSWORD="${1#*=}"
            shift
            ;;
        --db-password=*)
            DB_PASSWORD="${1#*=}"
            shift
            ;;
        --skip-import)
            SKIP_IMPORT=true
            shift
            ;;
        --help)
            echo "DarkEden v670 Database Setup Script"
            echo ""
            echo "Usage: $0 [options]"
            echo ""
            echo "Options:"
            echo "  --root-password=PASSWORD    MySQL root password"
            echo "  --db-password=PASSWORD       Password for elcastle user (default: elca005)"
            echo "  --skip-import                Skip importing SQL schema files"
            echo "  --help                      Show this help message"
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

# Function to check if MySQL is running
check_mysql() {
    print_info "Checking if MySQL/MariaDB is running..."
    if ! systemctl is-active --quiet mysql 2>/dev/null && ! systemctl is-active --quiet mariadb 2>/dev/null; then
        print_warning "MySQL/MariaDB service not running. Attempting to start..."
        if systemctl start mysql 2>/dev/null || systemctl start mariadb 2>/dev/null; then
            print_success "MySQL/MariaDB started successfully"
        else
            print_error "Failed to start MySQL/MariaDB. Please start it manually."
            exit 1
        fi
    else
        print_success "MySQL/MariaDB is running"
    fi
}

# Function to get MySQL root password
get_root_password() {
    if [ -z "$ROOT_PASSWORD" ]; then
        echo -n "Enter MySQL root password: "
        read -s ROOT_PASSWORD
        echo ""
    fi
}

# Function to test MySQL connection
test_mysql_connection() {
    print_info "Testing MySQL connection..."
    if mysql -u root -p"$ROOT_PASSWORD" -e "SELECT 1;" > /dev/null 2>&1; then
        print_success "MySQL connection successful"
        return 0
    else
        print_error "Failed to connect to MySQL. Please check your root password."
        return 1
    fi
}

# Function to create databases and user
setup_databases() {
    print_info "Creating databases and user..."
    
    mysql -u root -p"$ROOT_PASSWORD" <<EOF
-- Create databases
CREATE DATABASE IF NOT EXISTS DARKEDEN CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS USERINFO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create or update user with mysql_native_password for MySQL 8 and C++ compatibility
DROP USER IF EXISTS 'elcastle'@'localhost';
DROP USER IF EXISTS 'elcastle'@'%';
CREATE USER 'elcastle'@'localhost' IDENTIFIED WITH mysql_native_password BY '$DB_PASSWORD';
CREATE USER 'elcastle'@'%' IDENTIFIED WITH mysql_native_password BY '$DB_PASSWORD';

-- Grant privileges
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'localhost';
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'%';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'%';

FLUSH PRIVILEGES;
EOF

    print_success "Databases and user created successfully"
    print_info "User 'elcastle' created with mysql_native_password (MySQL 8 & C++ compatible)"
}

# Function to configure SQL mode
configure_sql_mode() {
    print_info "Configuring SQL mode for DarkEden compatibility..."
    
    mysql -u root -p"$ROOT_PASSWORD" <<EOF
-- Set SQL mode (removes NO_ZERO_DATE and STRICT_TRANS_TABLES for DarkEden compatibility)
SET GLOBAL sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- Also set for current session
SET SESSION sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
EOF

    print_success "SQL mode configured"
    print_warning "Note: SQL mode changes are session-based. For permanent changes, update /etc/mysql/my.cnf"
}

# Function to import SQL schema files
import_schema() {
    if [ "$SKIP_IMPORT" = true ]; then
        print_warning "Skipping schema import (--skip-import flag set)"
        return
    fi

    print_info "Checking for SQL schema files..."
    
    # Check if initdb directory exists
    if [ ! -d "$INITDB_DIR" ]; then
        print_warning "SQL schema directory not found: $INITDB_DIR"
        print_info "Looking for alternative locations..."
        
        # Try alternative locations
        if [ -d "$SCRIPT_DIR/initdb" ]; then
            INITDB_DIR="$SCRIPT_DIR/initdb"
        elif [ -d "initdb" ]; then
            INITDB_DIR="$(pwd)/initdb"
        else
            print_error "Could not find SQL schema files. Please ensure DARKEDEN.sql and USERINFO.sql are available."
            print_info "You can import them manually later using:"
            print_info "  mysql -u elcastle -p$DB_PASSWORD DARKEDEN < DARKEDEN.sql"
            print_info "  mysql -u elcastle -p$DB_PASSWORD USERINFO < USERINFO.sql"
            return
        fi
    fi

    print_info "Found SQL schema directory: $INITDB_DIR"

    # Import USERINFO schema
    if [ -f "$INITDB_DIR/USERINFO.sql" ]; then
        print_info "Importing USERINFO schema (this may take a few minutes)..."
        mysql -u root -p"$ROOT_PASSWORD" USERINFO < "$INITDB_DIR/USERINFO.sql"
        print_success "USERINFO schema imported successfully"
    else
        print_warning "USERINFO.sql not found in $INITDB_DIR"
    fi

    # Import DARKEDEN schema
    if [ -f "$INITDB_DIR/DARKEDEN.sql" ]; then
        print_info "Importing DARKEDEN schema (this may take several minutes - please be patient)..."
        mysql -u root -p"$ROOT_PASSWORD" DARKEDEN < "$INITDB_DIR/DARKEDEN.sql"
        print_success "DARKEDEN schema imported successfully"
    else
        print_warning "DARKEDEN.sql not found in $INITDB_DIR"
    fi
}

# Function to verify setup
verify_setup() {
    print_info "Verifying database setup..."
    
    # Test connection with elcastle user
    if mysql -u elcastle -p"$DB_PASSWORD" -e "USE DARKEDEN; SELECT 1;" > /dev/null 2>&1; then
        print_success "DARKEDEN database connection verified"
    else
        print_error "Failed to connect to DARKEDEN database with elcastle user"
        return 1
    fi
    
    if mysql -u elcastle -p"$DB_PASSWORD" -e "USE USERINFO; SELECT 1;" > /dev/null 2>&1; then
        print_success "USERINFO database connection verified"
    else
        print_error "Failed to connect to USERINFO database with elcastle user"
        return 1
    fi
    
    # Count tables
    DARKEDEN_TABLES=$(mysql -u elcastle -p"$DB_PASSWORD" -e "USE DARKEDEN; SHOW TABLES;" 2>/dev/null | wc -l)
    USERINFO_TABLES=$(mysql -u elcastle -p"$DB_PASSWORD" -e "USE USERINFO; SHOW TABLES;" 2>/dev/null | wc -l)
    
    print_info "DARKEDEN database: $DARKEDEN_TABLES tables"
    print_info "USERINFO database: $USERINFO_TABLES tables"
    
    if [ "$DARKEDEN_TABLES" -gt 0 ] && [ "$USERINFO_TABLES" -gt 0 ]; then
        print_success "Database setup verification complete!"
        return 0
    else
        print_warning "Some tables may be missing. Schema import may have been skipped or failed."
        return 0
    fi
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  DarkEden v670 Database Setup"
    echo "=========================================="
    echo ""
    
    # Check MySQL
    check_mysql
    
    # Get root password
    get_root_password
    
    # Test connection
    if ! test_mysql_connection; then
        print_error "Cannot proceed without MySQL root access"
        exit 1
    fi
    
    # Setup databases
    setup_databases
    
    # Configure SQL mode
    configure_sql_mode
    
    # Import schema
    import_schema
    
    # Verify setup
    verify_setup
    
    echo ""
    echo "=========================================="
    print_success "Database setup completed successfully!"
    echo "=========================================="
    echo ""
    echo "Database Configuration:"
    echo "  - DARKEDEN database: Ready"
    echo "  - USERINFO database: Ready"
    echo "  - User: elcastle"
    echo "  - Password: $DB_PASSWORD"
    echo ""
    echo "Next Steps:"
    echo "  1. Verify server configuration files match these credentials"
    echo "  2. Test server connection to database"
    echo "  3. Start the servers in order: loginserver -> sharedserver -> gameserver"
    echo ""
}

# Run main function
main

