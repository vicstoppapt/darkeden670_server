#!/bin/bash

###############################################################################
# DarkEden v670 - Database Export Script
#
# This script exports the DARKEDEN and USERINFO databases from an existing
# MySQL server (local or remote) to SQL dump files.
#
# Usage:
#   ./export_database.sh [options]
#
# Options:
#   --source-host=HOST        Source MySQL host (default: 127.0.0.1)
#   --source-port=PORT        Source MySQL port (default: 3306)
#   --source-user=USER        Source MySQL user (default: root)
#   --source-password=PASS    Source MySQL password
#   --output-dir=DIR          Output directory for SQL files (default: ./database_backup)
#   --databases=DB1,DB2       Comma-separated list of databases (default: DARKEDEN,USERINFO)
#   --structure-only          Export only table structure (no data)
#   --data-only               Export only data (no structure)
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
SOURCE_HOST="127.0.0.1"
SOURCE_PORT="3306"
SOURCE_USER="root"
SOURCE_PASSWORD=""
OUTPUT_DIR="$MODERNIZATION_DIR/database_backup"
DATABASES="DARKEDEN,USERINFO"
STRUCTURE_ONLY=false
DATA_ONLY=false

# Parse command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --source-host=*)
            SOURCE_HOST="${1#*=}"
            shift
            ;;
        --source-port=*)
            SOURCE_PORT="${1#*=}"
            shift
            ;;
        --source-user=*)
            SOURCE_USER="${1#*=}"
            shift
            ;;
        --source-password=*)
            SOURCE_PASSWORD="${1#*=}"
            shift
            ;;
        --output-dir=*)
            OUTPUT_DIR="${1#*=}"
            shift
            ;;
        --databases=*)
            DATABASES="${1#*=}"
            shift
            ;;
        --structure-only)
            STRUCTURE_ONLY=true
            shift
            ;;
        --data-only)
            DATA_ONLY=true
            shift
            ;;
        --help)
            echo "DarkEden v670 Database Export Script"
            echo ""
            echo "Usage: $0 [options]"
            echo ""
            echo "Options:"
            echo "  --source-host=HOST        Source MySQL host (default: 127.0.0.1)"
            echo "  --source-port=PORT        Source MySQL port (default: 3306)"
            echo "  --source-user=USER        Source MySQL user (default: root)"
            echo "  --source-password=PASS    Source MySQL password"
            echo "  --output-dir=DIR          Output directory (default: ./database_backup)"
            echo "  --databases=DB1,DB2       Databases to export (default: DARKEDEN,USERINFO)"
            echo "  --structure-only          Export only table structure"
            echo "  --data-only               Export only data"
            echo "  --help                    Show this help message"
            echo ""
            echo "Examples:"
            echo "  # Export from local MySQL"
            echo "  $0 --source-password=rootpass"
            echo ""
            echo "  # Export from remote MySQL"
            echo "  $0 --source-host=192.168.1.100 --source-user=admin --source-password=pass"
            echo ""
            echo "  # Export only structure"
            echo "  $0 --structure-only --source-password=rootpass"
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
    if [ -z "$SOURCE_PASSWORD" ]; then
        echo -n "Enter MySQL password for $SOURCE_USER@$SOURCE_HOST: "
        read -s SOURCE_PASSWORD
        echo ""
    fi
}

# Function to test connection
test_connection() {
    print_info "Testing connection to source MySQL server..."
    if mysql -h "$SOURCE_HOST" -P "$SOURCE_PORT" -u "$SOURCE_USER" -p"$SOURCE_PASSWORD" -e "SELECT 1;" > /dev/null 2>&1; then
        print_success "Connected to MySQL server at $SOURCE_HOST:$SOURCE_PORT"
        return 0
    else
        print_error "Failed to connect to MySQL server"
        return 1
    fi
}

# Function to check if database exists
check_database() {
    local db_name=$1
    if mysql -h "$SOURCE_HOST" -P "$SOURCE_PORT" -u "$SOURCE_USER" -p"$SOURCE_PASSWORD" -e "USE $db_name;" > /dev/null 2>&1; then
        return 0
    else
        return 1
    fi
}

# Function to export database
export_database() {
    local db_name=$1
    local output_file="$OUTPUT_DIR/${db_name}.sql"
    
    print_info "Exporting database: $db_name"
    
    # Build mysqldump options
    local dump_options="-h $SOURCE_HOST -P $SOURCE_PORT -u $SOURCE_USER -p$SOURCE_PASSWORD"
    dump_options="$dump_options --single-transaction --routines --triggers"
    dump_options="$dump_options --default-character-set=utf8mb4"
    
    if [ "$STRUCTURE_ONLY" = true ]; then
        dump_options="$dump_options --no-data"
        print_info "  Exporting structure only (no data)"
    elif [ "$DATA_ONLY" = true ]; then
        dump_options="$dump_options --no-create-info"
        print_info "  Exporting data only (no structure)"
    else
        print_info "  Exporting structure and data"
    fi
    
    # Export database
    if mysqldump $dump_options "$db_name" > "$output_file" 2>/dev/null; then
        local file_size=$(du -h "$output_file" | cut -f1)
        print_success "  Exported to: $output_file ($file_size)"
        return 0
    else
        print_error "  Failed to export $db_name"
        return 1
    fi
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  DarkEden v670 Database Export"
    echo "=========================================="
    echo ""
    
    # Get password if needed
    get_password
    
    # Test connection
    if ! test_connection; then
        print_error "Cannot proceed without MySQL connection"
        exit 1
    fi
    
    # Create output directory
    print_info "Creating output directory: $OUTPUT_DIR"
    mkdir -p "$OUTPUT_DIR"
    
    # Convert comma-separated databases to array
    IFS=',' read -ra DB_ARRAY <<< "$DATABASES"
    
    # Export each database
    local success_count=0
    local fail_count=0
    
    for db in "${DB_ARRAY[@]}"; do
        db=$(echo "$db" | xargs)  # Trim whitespace
        
        print_info "Processing database: $db"
        
        if check_database "$db"; then
            if export_database "$db"; then
                ((success_count++))
            else
                ((fail_count++))
            fi
        else
            print_warning "Database '$db' does not exist on source server, skipping..."
            ((fail_count++))
        fi
        
        echo ""
    done
    
    # Summary
    echo "=========================================="
    if [ $fail_count -eq 0 ]; then
        print_success "Export completed successfully!"
        echo "=========================================="
        echo ""
        echo "Exported files:"
        ls -lh "$OUTPUT_DIR"/*.sql 2>/dev/null | awk '{print "  " $9 " (" $5 ")"}'
        echo ""
        echo "Next steps:"
        echo "  1. Review the exported SQL files"
        echo "  2. Use import_database.sh to import into your new MySQL server"
        echo "  3. Or import manually: mysql -u user -p database < file.sql"
        echo ""
    else
        print_warning "Export completed with $fail_count error(s)"
        echo "=========================================="
        echo ""
        echo "Some databases may not have been exported."
        echo "Check the errors above and try again."
        echo ""
    fi
}

# Run main function
main

