#!/bin/bash

###############################################################################
# DarkEden v670 - Modern MySQL 8 Installation Script
#
# This script:
# 1. Completely removes all existing database software (MariaDB/MySQL)
# 2. Installs the latest MySQL 8 from official repository
# 3. Configures MySQL 8 for DarkEden with modern C++ compatibility
# 4. Sets up optimal settings for game server performance
#
###############################################################################

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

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

# Function to check if running as root for certain operations
check_sudo() {
    if [ "$EUID" -ne 0 ]; then 
        print_error "Some operations require sudo. Please run with sudo or enter password when prompted."
    fi
}

# Step 1: Stop all database services
stop_database_services() {
    print_info "Stopping all database services..."
    
    sudo systemctl stop mariadb 2>/dev/null || true
    sudo systemctl stop mysql 2>/dev/null || true
    sudo systemctl stop mysqld 2>/dev/null || true
    
    print_success "Database services stopped"
}

# Step 2: Remove all database packages
remove_database_packages() {
    print_info "Removing all database packages..."
    
    # Remove MariaDB packages
    sudo apt remove --purge -y \
        mariadb-server \
        mariadb-client \
        mariadb-common \
        mariadb-server-* \
        mariadb-client-* \
        mariadb-common-* \
        2>/dev/null || true
    
    # Remove MySQL packages
    sudo apt remove --purge -y \
        mysql-server \
        mysql-client \
        mysql-common \
        mysql-server-* \
        mysql-client-* \
        mysql-common-* \
        mysql-apt-config \
        2>/dev/null || true
    
    # Clean up
    sudo apt autoremove -y
    sudo apt autoclean
    
    print_success "Database packages removed"
}

# Step 3: Remove database data and configuration
remove_database_files() {
    print_info "Removing database files and configuration..."
    
    # Backup warning
    print_warning "Removing database directories. Any existing data will be lost!"
    
    # Remove data directories
    sudo rm -rf /var/lib/mysql
    sudo rm -rf /var/lib/mariadb
    sudo rm -rf /var/log/mysql
    sudo rm -rf /var/log/mariadb
    sudo rm -rf /etc/mysql
    sudo rm -rf /etc/mariadb
    
    # Remove any remaining config
    sudo rm -rf /etc/my.cnf
    sudo rm -rf /etc/mysql.cnf
    
    print_success "Database files removed"
}

# Step 4: Add MySQL official repository
add_mysql_repository() {
    print_info "Adding MySQL official repository..."
    
    # Download MySQL APT repository package
    cd /tmp
    wget -q https://dev.mysql.com/get/mysql-apt-config_0.8.29-1_all.deb -O mysql-apt-config.deb 2>/dev/null || {
        print_warning "Could not download MySQL APT config. Using default repository..."
        return 0
    }
    
    # Install repository configuration
    sudo DEBIAN_FRONTEND=noninteractive dpkg -i mysql-apt-config.deb 2>/dev/null || {
        print_warning "Repository config installation had issues, continuing with default..."
    }
    
    # Update package list
    sudo apt update
    
    print_success "MySQL repository added"
}

# Step 5: Install MySQL 8
install_mysql8() {
    print_info "Installing MySQL 8 Server and Client..."
    
    # Install MySQL 8
    sudo DEBIAN_FRONTEND=noninteractive apt install -y \
        mysql-server \
        mysql-client \
        libmysqlclient-dev
    
    print_success "MySQL 8 installed"
}

# Step 6: Start and enable MySQL
start_mysql() {
    print_info "Starting MySQL service..."
    
    sudo systemctl start mysql
    sudo systemctl enable mysql
    
    # Wait for MySQL to be ready
    sleep 3
    
    # Check if MySQL is running
    if sudo systemctl is-active --quiet mysql; then
        print_success "MySQL service is running"
    else
        print_error "MySQL service failed to start"
        exit 1
    fi
}

# Step 7: Configure MySQL 8 for DarkEden
configure_mysql8() {
    print_info "Configuring MySQL 8 for DarkEden with modern C++ compatibility..."
    
    # Create DarkEden configuration file
    sudo tee /etc/mysql/mysql.conf.d/darkeden.cnf > /dev/null <<'EOF'
[mysqld]
# DarkEden v670 - Modern MySQL 8 Configuration

# SQL Mode - Compatible with DarkEden (allows zero dates, relaxed constraints)
sql_mode = "ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION"

# Character Set - Modern UTF-8 support
character-set-server = utf8mb4
collation-server = utf8mb4_unicode_ci

# Connection Settings - Optimized for game server
max_allowed_packet = 1G
max_connections = 500
connect_timeout = 60
wait_timeout = 28800
interactive_timeout = 28800

# Performance Settings - Modern C++ application optimization
innodb_buffer_pool_size = 1G
innodb_log_file_size = 256M
innodb_log_buffer_size = 64M
innodb_flush_log_at_trx_commit = 2
innodb_flush_method = O_DIRECT
innodb_file_per_table = 1

# Query Cache (deprecated in MySQL 8, but kept for compatibility)
# query_cache_type = 0
# query_cache_size = 0

# Thread Settings
thread_cache_size = 50
table_open_cache = 4000
table_definition_cache = 2000

# Binary Logging (for replication/backup)
log_bin = /var/log/mysql/mysql-bin.log
binlog_format = ROW
expire_logs_days = 7
max_binlog_size = 100M

# Error Logging
log_error = /var/log/mysql/error.log
log_queries_not_using_indexes = 0
slow_query_log = 1
slow_query_log_file = /var/log/mysql/slow-query.log
long_query_time = 2

# Authentication - Use mysql_native_password for C++ compatibility
default-authentication-plugin = mysql_native_password

# Security
local_infile = 1

# Network
bind-address = 127.0.0.1

[client]
default-character-set = utf8mb4
port = 3306

[mysql]
default-character-set = utf8mb4
EOF

    print_success "MySQL configuration created"
    
    # Restart MySQL to apply configuration
    print_info "Restarting MySQL to apply configuration..."
    sudo systemctl restart mysql
    sleep 2
    
    if sudo systemctl is-active --quiet mysql; then
        print_success "MySQL restarted with new configuration"
    else
        print_error "MySQL failed to restart"
        exit 1
    fi
}

# Step 8: Set root password and secure installation
secure_mysql() {
    print_info "Securing MySQL installation..."
    
    # Check if root password is already set
    if sudo mysql -u root -e "SELECT 1;" > /dev/null 2>&1; then
        print_info "Root can access MySQL without password. Setting up secure installation..."
        
        # Set root password (you may want to change this)
        ROOT_PASSWORD="DarkEden2025!"
        
        print_warning "Setting MySQL root password to: $ROOT_PASSWORD"
        print_warning "You should change this after installation!"
        
        # Set root password
        sudo mysql -u root <<EOF
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '$ROOT_PASSWORD';
FLUSH PRIVILEGES;
EOF
        
        print_success "Root password set"
    else
        print_info "MySQL root password already configured"
    fi
}

# Step 9: Verify installation
verify_installation() {
    print_info "Verifying MySQL 8 installation..."
    
    # Check version
    MYSQL_VERSION=$(mysql --version 2>/dev/null || echo "Not found")
    print_info "MySQL Version: $MYSQL_VERSION"
    
    # Check if MySQL is running
    if sudo systemctl is-active --quiet mysql; then
        print_success "MySQL service is running"
    else
        print_error "MySQL service is not running"
        return 1
    fi
    
    # Check SQL mode
    SQL_MODE=$(sudo mysql -u root -e "SELECT @@sql_mode;" 2>/dev/null | tail -n 1)
    print_info "SQL Mode: $SQL_MODE"
    
    # Check character set
    CHARSET=$(sudo mysql -u root -e "SHOW VARIABLES LIKE 'character_set_server';" 2>/dev/null | tail -n 1 | awk '{print $2}')
    print_info "Character Set: $CHARSET"
    
    # Check authentication plugin
    AUTH_PLUGIN=$(sudo mysql -u root -e "SHOW VARIABLES LIKE 'default_authentication_plugin';" 2>/dev/null | tail -n 1 | awk '{print $2}')
    print_info "Authentication Plugin: $AUTH_PLUGIN"
    
    print_success "MySQL 8 installation verified"
}

# Main execution
main() {
    echo ""
    echo "=========================================="
    echo "  Modern MySQL 8 Installation"
    echo "  for DarkEden v670"
    echo "=========================================="
    echo ""
    
    print_warning "This will remove ALL existing database software!"
    print_warning "Any existing databases will be deleted!"
    echo ""
    read -p "Continue? (yes/no): " confirm
    
    if [ "$confirm" != "yes" ]; then
        print_info "Installation cancelled"
        exit 0
    fi
    
    # Execute steps
    stop_database_services
    remove_database_packages
    remove_database_files
    add_mysql_repository
    install_mysql8
    start_mysql
    configure_mysql8
    secure_mysql
    verify_installation
    
    echo ""
    echo "=========================================="
    print_success "MySQL 8 Installation Complete!"
    echo "=========================================="
    echo ""
    echo "MySQL 8 is now installed and configured for DarkEden"
    echo ""
    echo "Next steps:"
    echo "  1. Run: ./database_setup.sh"
    echo "  2. Or migrate from existing database using export/import scripts"
    echo ""
    echo "Default root password: DarkEden2025!"
    print_warning "Please change the root password!"
    echo ""
}

# Run main function
main

