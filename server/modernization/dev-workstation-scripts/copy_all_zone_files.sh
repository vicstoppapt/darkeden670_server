#!/bin/bash
# Script to copy all missing zone files to the data directory
# This script checks the database for required zone files and copies them from backup/prod directories

DATA_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data"
BACKUP_DIR="/mnt/c/games/DarkEdenv670/server/dev-workstation/data/20060822MapBackup"
PROD_DIR="/mnt/c/games/DarkEdenv670/server/prod-environment/darkeden/vs/data"
MYSQL_PASS="Root@123"

echo "Checking for missing zone files..."

# Query all zone filenames from database
mysql -u root -p"${MYSQL_PASS}" DARKEDEN -N -e "SELECT SMPFilename FROM ZoneInfo WHERE SMPFilename IS NOT NULL AND SMPFilename != '';" | while read smp_file; do
    # Convert to lowercase (as the code does)
    smp_lower=$(echo "$smp_file" | tr '[:upper:]' '[:lower:]')
    ssi_file="${smp_file%.smp}.ssi"
    ssi_lower=$(echo "$ssi_file" | tr '[:upper:]' '[:lower:]')
    
    # Check if file exists in data directory
    if [ ! -f "${DATA_DIR}/${smp_lower}" ]; then
        echo "MISSING: ${smp_lower}"
        
        # Try to copy from backup directory
        if [ -f "${BACKUP_DIR}/${smp_file}" ]; then
            cp "${BACKUP_DIR}/${smp_file}" "${DATA_DIR}/${smp_lower}"
            echo "  -> Copied from backup: ${smp_file}"
            
            # Also copy .ssi file if it exists
            if [ -f "${BACKUP_DIR}/${ssi_file}" ]; then
                cp "${BACKUP_DIR}/${ssi_file}" "${DATA_DIR}/${ssi_lower}"
                echo "  -> Copied SSI from backup: ${ssi_file}"
            fi
        # Try to copy from prod directory
        elif [ -f "${PROD_DIR}/${smp_file}" ]; then
            cp "${PROD_DIR}/${smp_file}" "${DATA_DIR}/${smp_lower}"
            echo "  -> Copied from prod: ${smp_file}"
            
            # Also copy .ssi file if it exists
            if [ -f "${PROD_DIR}/${ssi_file}" ]; then
                cp "${PROD_DIR}/${ssi_file}" "${DATA_DIR}/${ssi_lower}"
                echo "  -> Copied SSI from prod: ${ssi_file}"
            fi
        else
            echo "  -> NOT FOUND in backup or prod directories!"
        fi
    fi
done

echo ""
echo "Verification: Counting zone files in data directory..."
echo "Total .smp files: $(ls -1 ${DATA_DIR}/*.smp 2>/dev/null | wc -l)"
echo "Total .ssi files: $(ls -1 ${DATA_DIR}/*.ssi 2>/dev/null | wc -l)"

