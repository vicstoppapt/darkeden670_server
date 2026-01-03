#!/bin/bash

################################################################################
# DarkEden v670 - Clean and Recreate Database with Modern MySQL 8 Schema
################################################################################
# This script:
# 1. Drops existing DARKEDEN and USERINFO databases
# 2. Extracts and modernizes schema from backup files
# 3. Creates fresh databases with modern MySQL 8 compatible schema
# 4. Imports the modernized schema
################################################################################

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODERNIZATION_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SERVER_DIR="$(cd "$MODERNIZATION_DIR/.." && pwd)"
BACKUP_DIR="${MODERNIZATION_DIR}/database_backup"
INITDB_DIR="${MODERNIZATION_DIR}/initdb"
DB_PASSWORD="elca005"
ROOT_PASSWORD="${MYSQL_ROOT_PASSWORD:-}"

# Check for command line argument
if [ "$1" = "--root-password" ] && [ -n "$2" ]; then
    ROOT_PASSWORD="$2"
fi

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

# Get MySQL root password
get_root_password() {
    if [ -z "$ROOT_PASSWORD" ]; then
        echo -n "Enter MySQL root password: "
        read -s ROOT_PASSWORD
        echo ""
    fi
}

# Test MySQL connection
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

# Modernize SQL file for MySQL 8
modernize_sql_file() {
    local input_file="$1"
    local output_file="$2"
    
    print_info "Modernizing SQL file: $(basename "$input_file")"
    
    # Create output directory if it doesn't exist
    mkdir -p "$(dirname "$output_file")"
    
    # Process the SQL file to make it MySQL 8 compatible
    sed -E \
        -e 's/ENGINE=MyISAM/ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' \
        -e 's/ENGINE=InnoDB/ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' \
        -e 's/ENGINE=MEMORY/ENGINE=MEMORY DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' \
        -e 's/ENGINE=HEAP/ENGINE=MEMORY DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' \
        -e 's/TYPE=MyISAM/ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' \
        -e 's/TYPE=InnoDB/ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' \
        -e 's/TYPE=HEAP/ENGINE=MEMORY DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci/g' \
        -e '/SET SQL_MODE.*MYSQL40/d' \
        -e 's/DEFAULT '\''0000-00-00'\''/DEFAULT NULL/g' \
        -e 's/DEFAULT '\''0000-00-00 00:00:00'\''/DEFAULT NULL/g' \
        -e 's/date NOT NULL DEFAULT NULL/date DEFAULT NULL/g' \
        -e 's/datetime NOT NULL DEFAULT NULL/datetime DEFAULT NULL/g' \
        -e 's/timestamp NOT NULL DEFAULT NULL/timestamp DEFAULT NULL/g' \
        "$input_file" > "$output_file"
    
    # Remove MySQL 4 specific compatibility settings
    sed -i \
        -e '/SQL_MODE.*MYSQL40/d' \
        -e '/NO_AUTO_VALUE_ON_ZERO.*MYSQL40/d' \
        "$output_file"
    
    # Add MySQL 8 compatible header
    {
        echo "-- Modern MySQL 8 Schema for DarkEden v670"
        echo "-- Generated from: $(basename "$input_file")"
        echo "-- Date: $(date '+%Y-%m-%d %H:%M:%S')"
        echo ""
        echo "SET NAMES utf8mb4;"
        echo "SET FOREIGN_KEY_CHECKS = 0;"
        echo "SET sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';"
        echo ""
        cat "$output_file"
        echo ""
        echo "SET FOREIGN_KEY_CHECKS = 1;"
    } > "${output_file}.tmp" && mv "${output_file}.tmp" "$output_file"
    
    print_success "Modernized SQL file created: $(basename "$output_file")"
}

# Drop existing databases
drop_databases() {
    print_warning "Dropping existing databases..."
    
    mysql -u root -p"$ROOT_PASSWORD" <<EOF
DROP DATABASE IF EXISTS DARKEDEN;
DROP DATABASE IF EXISTS USERINFO;
EOF
    
    print_success "Existing databases dropped"
}

# Create fresh databases
create_databases() {
    print_info "Creating fresh databases with modern settings..."
    
    mysql -u root -p"$ROOT_PASSWORD" <<EOF
CREATE DATABASE DARKEDEN 
    CHARACTER SET utf8mb4 
    COLLATE utf8mb4_unicode_ci;

CREATE DATABASE USERINFO 
    CHARACTER SET utf8mb4 
    COLLATE utf8mb4_unicode_ci;
EOF
    
    print_success "Databases created"
}

# Create or update user
setup_user() {
    print_info "Setting up database user..."
    
    mysql -u root -p"$ROOT_PASSWORD" <<EOF
DROP USER IF EXISTS 'elcastle'@'localhost';
DROP USER IF EXISTS 'elcastle'@'%';

CREATE USER 'elcastle'@'localhost' 
    IDENTIFIED WITH mysql_native_password BY '$DB_PASSWORD';
CREATE USER 'elcastle'@'%' 
    IDENTIFIED WITH mysql_native_password BY '$DB_PASSWORD';

GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'localhost';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'localhost';
GRANT ALL PRIVILEGES ON DARKEDEN.* TO 'elcastle'@'%';
GRANT ALL PRIVILEGES ON USERINFO.* TO 'elcastle'@'%';

FLUSH PRIVILEGES;
EOF
    
    print_success "User 'elcastle' created with mysql_native_password (MySQL 8 compatible)"
}

# Import modernized schema
import_schema() {
    local db_name="$1"
    local schema_file="$2"
    
    if [ ! -f "$schema_file" ]; then
        print_warning "Schema file not found: $schema_file"
        return 1
    fi
    
    print_info "Importing modernized schema into $db_name (this may take several minutes)..."
    
    local start_time=$(date +%s)
    if mysql -u root -p"$ROOT_PASSWORD" "$db_name" < "$schema_file" 2>&1; then
        local end_time=$(date +%s)
        local duration=$((end_time - start_time))
        print_success "Schema imported successfully (took ${duration}s)"
        return 0
    else
        print_error "Failed to import schema"
        return 1
    fi
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  DarkEden v670 - Modern Database Setup"
    echo "=========================================="
    echo ""
    
    # Get root password
    get_root_password
    
    # Test connection
    if ! test_mysql_connection; then
        exit 1
    fi
    
    # Check for backup files
    if [ ! -f "$BACKUP_DIR/DARKEDEN.sql" ]; then
        print_error "Backup file not found: $BACKUP_DIR/DARKEDEN.sql"
        print_info "Please ensure the database backup file exists."
        exit 1
    fi
    
    # Create initdb directory if it doesn't exist
    mkdir -p "$INITDB_DIR"
    
    # Modernize SQL files
    print_info "Modernizing SQL schema files for MySQL 8..."
    modernize_sql_file "$BACKUP_DIR/DARKEDEN.sql" "$INITDB_DIR/DARKEDEN_modern.sql"
    
    # Check if USERINFO backup exists
    if [ -f "$BACKUP_DIR/USERINFO.sql" ]; then
        modernize_sql_file "$BACKUP_DIR/USERINFO.sql" "$INITDB_DIR/USERINFO_modern.sql"
    else
        print_warning "USERINFO.sql backup not found, will create minimal schema"
        # Create minimal USERINFO schema
        cat > "$INITDB_DIR/USERINFO_modern.sql" <<'EOF'
-- Modern MySQL 8 Schema for DarkEden v670 - USERINFO
-- Minimal schema based on server code requirements

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- LoginData table (from CLLoginHandler.cpp)
CREATE TABLE IF NOT EXISTS LoginData (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    LoginIP varchar(50) DEFAULT NULL,
    LoginDate datetime DEFAULT NULL,
    PRIMARY KEY (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- LoginPlayerData table (from CLLoginHandler.cpp)
CREATE TABLE IF NOT EXISTS LoginPlayerData (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    IP varchar(50) DEFAULT NULL,
    Date date DEFAULT NULL,
    Time time DEFAULT NULL,
    KEY idx_PlayerID (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- LogoutPlayerData table
CREATE TABLE IF NOT EXISTS LogoutPlayerData (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    IP varchar(50) DEFAULT NULL,
    Date date DEFAULT NULL,
    Time time DEFAULT NULL,
    KEY idx_PlayerID (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- UserStat table
CREATE TABLE IF NOT EXISTS UserStat (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    StatType varchar(50) DEFAULT NULL,
    StatValue int(11) DEFAULT 0,
    KEY idx_PlayerID (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- UserStatus table
CREATE TABLE IF NOT EXISTS UserStatus (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    Status varchar(50) DEFAULT NULL,
    Value varchar(255) DEFAULT NULL,
    PRIMARY KEY (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;
EOF
    fi
    
    # Drop existing databases
    drop_databases
    
    # Create fresh databases
    create_databases
    
    # Setup user
    setup_user
    
    # Import modernized schemas
    print_info "Importing modernized schemas..."
    import_schema "DARKEDEN" "$INITDB_DIR/DARKEDEN_modern.sql"
    
    if [ -f "$INITDB_DIR/USERINFO_modern.sql" ]; then
        import_schema "USERINFO" "$INITDB_DIR/USERINFO_modern.sql"
    fi
    
    # Verify setup
    print_info "Verifying database setup..."
    DARKEDEN_TABLES=$(mysql -u elcastle -p"$DB_PASSWORD" -e "USE DARKEDEN; SHOW TABLES;" 2>/dev/null | wc -l)
    USERINFO_TABLES=$(mysql -u elcastle -p"$DB_PASSWORD" -e "USE USERINFO; SHOW TABLES;" 2>/dev/null | wc -l)
    
    DARKEDEN_TABLES=$((DARKEDEN_TABLES - 1))
    USERINFO_TABLES=$((USERINFO_TABLES - 1))
    
    print_info "DARKEDEN database: $DARKEDEN_TABLES tables"
    print_info "USERINFO database: $USERINFO_TABLES tables"
    
    echo ""
    echo "=========================================="
    print_success "Database setup completed successfully!"
    echo "=========================================="
    echo ""
    echo "Database Configuration:"
    echo "  - DARKEDEN database: Ready ($DARKEDEN_TABLES tables)"
    echo "  - USERINFO database: Ready ($USERINFO_TABLES tables)"
    echo "  - User: elcastle"
    echo "  - Password: elca005"
    echo ""
    echo "Modernized schema files:"
    echo "  - $INITDB_DIR/DARKEDEN_modern.sql"
    echo "  - $INITDB_DIR/USERINFO_modern.sql"
    echo ""
    echo "Next Steps:"
    echo "  1. Verify server configuration files match these credentials"
    echo "  2. Test server connection to database"
    echo "  3. Start the servers in order: loginserver -> sharedserver -> gameserver"
    echo ""
}

# Run main function
main "$@"

