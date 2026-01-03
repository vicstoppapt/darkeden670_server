#!/bin/bash
# ============================================================
# DarkEden v670 - Show All Users Script
# ============================================================
# Displays all player accounts in a formatted table
# ============================================================

DB_USER="elcastle"
DB_PASS="elca005"
DB_HOST="127.0.0.1"
DB_NAME="DARKEDEN"

echo "============================================================"
echo "DarkEden v670 - All User Accounts"
echo "============================================================"
echo ""

mysql -u "$DB_USER" -p"$DB_PASS" -h "$DB_HOST" "$DB_NAME" <<EOF
SELECT 
    PlayerID AS 'Username',
    COALESCE(Name, '') AS 'Character Name',
    CASE Author
        WHEN 0 THEN 'Admin'
        WHEN 1 THEN 'GM'
        WHEN 2 THEN 'Normal'
        ELSE 'Unknown'
    END AS 'Account Type',
    Access AS 'Status',
    LogOn AS 'Login Status',
    LastLoginDate AS 'Last Login',
    creation_date AS 'Created'
FROM Player
ORDER BY 
    Author ASC,
    PlayerID ASC;
EOF

echo ""
echo "============================================================"
echo "Summary:"
echo "============================================================"

mysql -u "$DB_USER" -p"$DB_PASS" -h "$DB_HOST" "$DB_NAME" <<EOF
SELECT 
    CASE Author
        WHEN 0 THEN 'Admin'
        WHEN 1 THEN 'GM'
        WHEN 2 THEN 'Normal'
        ELSE 'Unknown'
    END AS 'Account Type',
    COUNT(*) AS 'Count'
FROM Player
GROUP BY Author
ORDER BY Author;
EOF

echo ""
mysql -u "$DB_USER" -p"$DB_PASS" -h "$DB_HOST" "$DB_NAME" -e "SELECT COUNT(*) AS 'Total Accounts' FROM Player;" 2>/dev/null

echo ""
echo "============================================================"
echo "Test Accounts:"
echo "============================================================"
echo "  Username: test"
echo "  Password: test123"
echo "  Type: Normal Player"
echo ""
echo "  Username: gm"
echo "  Password: gm123"
echo "  Type: Game Master (GM)"
echo "============================================================"

