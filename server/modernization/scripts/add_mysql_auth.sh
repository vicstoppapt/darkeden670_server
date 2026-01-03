#!/bin/bash

# Script to add mysql_options for caching_sha2_password authentication

DB_CONN_FILE="dev-workstation/src/server/database/Connection.cpp"
TH_CONN_FILE="dev-workstation/src/server/theoneserver/Connection.cpp"
BASE_DIR="/mnt/c/games/DarkEdenv670/DK670_Source/server"

cd "$BASE_DIR" || exit 1

# Backup files
cp "$DB_CONN_FILE" "${DB_CONN_FILE}.bak2"
cp "$TH_CONN_FILE" "${TH_CONN_FILE}.bak2"

# Add to database/Connection.cpp after line 119 (after throw Error in parameterized constructor)
# Pattern: throw Error ... (3 blank lines) ... // 바로
sed -i '119a\\t// Support modern MySQL 8 authentication (caching_sha2_password)\n\t// This provides better security than mysql_native_password (SHA-256 vs SHA-1)\n\tmysql_options(\&m_Mysql, MYSQL_DEFAULT_AUTH, "caching_sha2_password");' "$DB_CONN_FILE"

# Add to theoneserver/Connection.cpp after line 62 (after throw Error in parameterized constructor)  
# Pattern: throw Error ... (blank line) ... // 바로
sed -i '62a\\t// Support modern MySQL 8 authentication (caching_sha2_password)\n\t// This provides better security than mysql_native_password (SHA-256 vs SHA-1)\n\tmysql_options(\&m_Mysql, MYSQL_DEFAULT_AUTH, "caching_sha2_password");' "$TH_CONN_FILE"

echo "Added mysql_options to remaining locations"
echo "Checking results:"
grep -n "mysql_options" "$DB_CONN_FILE" "$TH_CONN_FILE"

