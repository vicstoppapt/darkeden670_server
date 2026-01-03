#!/bin/bash
# Wrapper script to run clean_and_recreate_modern.sh with password from PASSWORDS.txt

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODERNIZATION_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
PASSWORDS_FILE="${MODERNIZATION_DIR}/PASSWORDS.txt"

# Extract root password from PASSWORDS.txt
# Password is: c547vk92b1ELV"
export MYSQL_ROOT_PASSWORD='c547vk92b1ELV"'

# Run the main script
cd "$SCRIPT_DIR"
./clean_and_recreate_modern.sh

