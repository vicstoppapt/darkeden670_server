#!/bin/bash

###############################################################################
# DarkEden v670 - Database Import Script
#
# This script imports SQL dump files into MySQL databases.
# Use this after exporting from your existing database.
#
# Usage:
#   ./import_database.sh [options]
#
# Options:
#   --target-host=HOST        Target MySQL host (default: 127.0.0.1)
#   --target-port=PORT        Target MySQL port (default: 3306)
#   --target-user=USER        Target MySQL user (default: root)
#   --target-password=PASS    Target MySQL password
#   --input-dir=DIR           Input directory with SQL files (default: ./database_backup)
#   --files=FILE1,FILE2       Specific SQL files to import (default: all .sql files)
#   --drop-existing           Drop existing databases before import
#   --create-databases        Create databases if they don't exist
#   --help                    Show this help message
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
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODERNIZATION_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SERVER_DIR="$(cd "$MODERNIZATION_DIR/.." && pwd)"
TARGET_HOST="127.0.0.1"
TARGET_PORT="3306"
TARGET_USER="root"
TARGET_PASSWORD=""
INPUT_DIR="$MODERNIZATION_DIR/database_backup"
FILES=""
DROP_EXISTING=false
CREATE_DATABASES=true

# Parse command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --target-host=*)
            TARGET_HOST="${1#*=}"
            shift
            ;;
        --target-port=*)
            TARGET_PORT="${1#*=}"
            shift
            ;;
        --target-user=*)
            TARGET_USER="${1#*=}"
            shift
            ;;
        --target-password=*)
            TARGET_PASSWORD="${1#*=}"
            shift
            ;;
        --input-dir=*)
            INPUT_DIR="${1#*=}"
            shift
            ;;
        --files=*)
            FILES="${1#*=}"
            shift
            ;;
        --drop-existing)
            DROP_EXISTING=true
            shift
            ;;
        --create-databases)
            CREATE_DATABASES=true
            shift
            ;;
        --help)
            echo "DarkEden v670 Database Import Script"
            echo ""
            echo "Usage: $0 [options]"
            echo ""
            echo "Options:"
            echo "  --target-host=HOST        Target MySQL host (default: 127.0.0.1)"
            echo "  --target-port=PORT        Target MySQL port (default: 3306)"
            echo "  --target-user=USER        Target MySQL user (default: root)"
            echo "  --target-password=PASS    Target MySQL password"
            echo "  --input-dir=DIR           Input directory (default: ./database_backup)"
            echo "  --files=FILE1,FILE2       Specific files to import"
            echo "  --drop-existing           Drop existing databases before import"
            echo "  --create-databases        Create databases if needed (default: true)"
            echo "  --help                    Show this help message"
            echo ""
            echo "Examples:"
            echo "  # Import all SQL files from database_backup directory"
            echo "  $0 --target-password=rootpass"
            echo ""
            echo "  # Import specific files"
            echo "  $0 --files=DARKEDEN.sql,USERINFO.sql --target-password=rootpass"
            echo ""
            echo "  # Import and drop existing databases"
            echo "  $0 --drop-existing --target-password=rootpass"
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

# Function to get password if not provided
get_password() {
    if [ -z "$TARGET_PASSWORD" ]; then
        echo -n "Enter MySQL password for $TARGET_USER@$TARGET_HOST: "
        read -s TARGET_PASSWORD
        echo ""
    fi
}

# Function to test connection
test_connection() {
    print_info "Testing connection to target MySQL server..."
    if mysql -h "$TARGET_HOST" -P "$TARGET_PORT" -u "$TARGET_USER" -p"$TARGET_PASSWORD" -e "SELECT 1;" > /dev/null 2>&1; then
        print_success "Connected to MySQL server at $TARGET_HOST:$TARGET_PORT"
        return 0
    else
        print_error "Failed to connect to MySQL server"
        return 1
    fi
}

# Function to extract database name from SQL file
extract_database_name() {
    local sql_file=$1
    local db_name=$(basename "$sql_file" .sql)
    echo "$db_name"
}

# Function to check if database exists
database_exists() {
    local db_name=$1
    local result=$(mysql -h "$TARGET_HOST" -P "$TARGET_PORT" -u "$TARGET_USER" -p"$TARGET_PASSWORD" -e "SHOW DATABASES LIKE '$db_name';" 2>/dev/null | grep -c "$db_name" || echo "0")
    if [ "$result" -gt 0 ]; then
        return 0
    else
        return 1
    fi
}

# Function to create database
create_database() {
    local db_name=$1
    print_info "Creating database: $db_name"
    mysql -h "$TARGET_HOST" -P "$TARGET_PORT" -u "$TARGET_USER" -p"$TARGET_PASSWORD" -e "CREATE DATABASE IF NOT EXISTS $db_name CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>/dev/null
    print_success "Database $db_name created"
}

# Function to drop database
drop_database() {
    local db_name=$1
    print_warning "Dropping existing database: $db_name"
    mysql -h "$TARGET_HOST" -P "$TARGET_PORT" -u "$TARGET_USER" -p"$TARGET_PASSWORD" -e "DROP DATABASE IF EXISTS $db_name;" 2>/dev/null
    print_success "Database $db_name dropped"
}

# Function to import SQL file
import_file() {
    local sql_file=$1
    local db_name=$(extract_database_name "$sql_file")
    
    print_info "Importing: $sql_file into database: $db_name"
    
    # Check if database exists
    if ! database_exists "$db_name"; then
        if [ "$CREATE_DATABASES" = true ]; then
            create_database "$db_name"
        else
            print_error "Database $db_name does not exist and --create-databases is not set"
            return 1
        fi
    fi
    
    # Import SQL file
    local start_time=$(date +%s)
    if mysql -h "$TARGET_HOST" -P "$TARGET_PORT" -u "$TARGET_USER" -p"$TARGET_PASSWORD" "$db_name" < "$sql_file" 2>/dev/null; then
        local end_time=$(date +%s)
        local duration=$((end_time - start_time))
        local file_size=$(du -h "$sql_file" | cut -f1)
        print_success "  Imported successfully ($file_size, took ${duration}s)"
        
        # Count tables
        local table_count=$(mysql -h "$TARGET_HOST" -P "$TARGET_PORT" -u "$TARGET_USER" -p"$TARGET_PASSWORD" "$db_name" -e "SHOW TABLES;" 2>/dev/null | wc -l)
        table_count=$((table_count - 1))  # Subtract header
        print_info "  Tables in database: $table_count"
        
        return 0
    else
        print_error "  Failed to import $sql_file"
        return 1
    fi
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  DarkEden v670 Database Import"
    echo "=========================================="
    echo ""
    
    # Get password if needed
    get_password
    
    # Test connection
    if ! test_connection; then
        print_error "Cannot proceed without MySQL connection"
        exit 1
    fi
    
    # Check input directory
    if [ ! -d "$INPUT_DIR" ]; then
        print_error "Input directory not found: $INPUT_DIR"
        exit 1
    fi
    
    print_info "Looking for SQL files in: $INPUT_DIR"
    
    # Determine which files to import
    local files_to_import=()
    
    if [ -n "$FILES" ]; then
        # Import specific files
        IFS=',' read -ra FILE_ARRAY <<< "$FILES"
        for file in "${FILE_ARRAY[@]}"; do
            file=$(echo "$file" | xargs)  # Trim whitespace
            if [[ "$file" != *.sql ]]; then
                file="${file}.sql"
            fi
            local full_path="$INPUT_DIR/$file"
            if [ -f "$full_path" ]; then
                files_to_import+=("$full_path")
            else
                print_warning "File not found: $full_path"
            fi
        done
    else
        # Import all SQL files in directory
        while IFS= read -r -d '' file; do
            files_to_import+=("$file")
        done < <(find "$INPUT_DIR" -maxdepth 1 -name "*.sql" -type f -print0 2>/dev/null)
    fi
    
    if [ ${#files_to_import[@]} -eq 0 ]; then
        print_error "No SQL files found to import"
        exit 1
    fi
    
    print_info "Found ${#files_to_import[@]} SQL file(s) to import"
    echo ""
    
    # Process each file
    local success_count=0
    local fail_count=0
    
    for sql_file in "${files_to_import[@]}"; do
        local db_name=$(extract_database_name "$sql_file")
        
        # Drop database if requested
        if [ "$DROP_EXISTING" = true ] && database_exists "$db_name"; then
            drop_database "$db_name"
        fi
        
        # Import file
        if import_file "$sql_file"; then
            ((success_count++))
        else
            ((fail_count++))
        fi
        
        echo ""
    done
    
    # Summary
    echo "=========================================="
    if [ $fail_count -eq 0 ]; then
        print_success "Import completed successfully!"
        echo "=========================================="
        echo ""
        echo "Imported ${success_count} database(s)"
        echo ""
        echo "Next steps:"
        echo "  1. Verify the import: ./verify_database.sh"
        echo "  2. Update server configuration if needed"
        echo "  3. Start your servers"
        echo ""
    else
        print_warning "Import completed with $fail_count error(s)"
        echo "=========================================="
        echo ""
        echo "Some files may not have been imported."
        echo "Check the errors above and try again."
        echo ""
    fi
}

# Run main function
main

