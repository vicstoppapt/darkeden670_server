#!/bin/bash
# ============================================================
# DarkEden v670 - List All Accounts Script
# ============================================================
# Lists all player accounts in the database
# ============================================================

DB_USER="elcastle"
DB_PASS="elca005"
DB_HOST="127.0.0.1"
DB_NAME="DARKEDEN"

echo "============================================================"
echo "DarkEden v670 - Account List"
echo "============================================================"
echo ""

mysql -u "$DB_USER" -p"$DB_PASS" -h "$DB_HOST" "$DB_NAME" <<EOF
SELECT 
    PlayerID AS 'Username',
    Name AS 'Character Name',
    CASE Author
        WHEN 0 THEN 'Admin'
        WHEN 1 THEN 'GM'
        WHEN 2 THEN 'Normal'
        ELSE 'Unknown'
    END AS 'Account Type',
    Access AS 'Status',
    LogOn AS 'Login Status',
    LastLoginDate AS 'Last Login'
FROM Player
ORDER BY Author ASC, PlayerID ASC;
EOF

echo ""
echo "============================================================"
echo "Account Type Legend:"
echo "  Admin  = Full administrator privileges (Author = 0)"
echo "  GM     = Game Master privileges (Author = 1)"
echo "  Normal = Regular player (Author = 2)"
echo "============================================================"

