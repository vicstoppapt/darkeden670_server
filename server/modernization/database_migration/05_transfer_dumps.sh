#!/bin/bash
# Script to transfer dump files from VMware to WSL
# This is a template - customize with your actual paths

VMWARE_USER="user"
VMWARE_HOST="vmware-ip-or-hostname"
VMWARE_DUMP_PATH="/path/to/dumps"
WSL_DUMP_PATH="/mnt/c/games/DarkEdenv670/server/modernization/database_migration/table_dumps"

echo "Transferring database dumps from VMware to WSL..."
echo "=========================================="

# Method 1: Using SCP (if SSH is available)
if [ -n "$VMWARE_HOST" ] && [ "$VMWARE_HOST" != "vmware-ip-or-hostname" ]; then
    echo "Using SCP to transfer files..."
    mkdir -p "$WSL_DUMP_PATH"
    scp -r $VMWARE_USER@$VMWARE_HOST:$VMWARE_DUMP_PATH/* "$WSL_DUMP_PATH/"
    
    if [ $? -eq 0 ]; then
        echo "✓ Files transferred successfully!"
    else
        echo "✗ Transfer failed!"
        exit 1
    fi
else
    echo ""
    echo "Manual Transfer Required:"
    echo "=========================================="
    echo ""
    echo "Option 1: Shared Folder (VMware)"
    echo "  1. Copy dump files from VMware to a shared folder"
    echo "  2. Access from Windows: \\\\vmware-host\\shared\\dumps"
    echo "  3. Copy to WSL: cp /mnt/c/path/to/dumps/* database_migration/table_dumps/"
    echo ""
    echo "Option 2: USB Drive"
    echo "  1. Copy dump files to USB drive on VMware"
    echo "  2. Copy to Windows"
    echo "  3. Copy to WSL: cp /mnt/c/path/to/dumps/* database_migration/table_dumps/"
    echo ""
    echo "Option 3: Network Share"
    echo "  1. Set up network share on VMware"
    echo "  2. Mount in WSL: sudo mount -t cifs //vmware-ip/share /mnt/vmware"
    echo "  3. Copy files from /mnt/vmware to database_migration/table_dumps/"
    echo ""
    echo "After transferring, verify files:"
    echo "  ls -lh database_migration/table_dumps/ | wc -l"
    echo ""
    read -p "Press Enter when files are transferred..."
fi

# Verify files
if [ -d "$WSL_DUMP_PATH" ]; then
    FILE_COUNT=$(find "$WSL_DUMP_PATH" -name "*.sql" | wc -l)
    echo ""
    echo "Verification:"
    echo "  Files found: $FILE_COUNT"
    
    if [ $FILE_COUNT -gt 0 ]; then
        echo "  ✓ Files are ready for import"
        echo ""
        echo "Next step: Run 07_import_tables.sh"
    else
        echo "  ✗ No .sql files found in $WSL_DUMP_PATH"
    fi
fi

