#!/bin/bash
# Check MySQL connection and diagnose connection issues

echo "=========================================="
echo "MySQL Connection Diagnostic"
echo "=========================================="

# Test basic connection
echo -e "\n1. Testing MySQL connection..."
mysql -u elcastle -pelca005 -e "SELECT 'Connection OK' as Status, VERSION() as MySQL_Version;" DARKEDEN 2>&1 | grep -v Warning

# Check active connections
echo -e "\n2. Active MySQL connections:"
mysql -u elcastle -pelca005 -e "SELECT COUNT(*) as Active_Connections FROM information_schema.processlist;" 2>&1 | grep -v Warning

# Check timeout settings
echo -e "\n3. MySQL timeout settings:"
mysql -u elcastle -pelca005 -e "SHOW VARIABLES LIKE '%timeout%';" 2>&1 | grep -E 'wait_timeout|interactive_timeout|connect_timeout' | grep -v Warning

# Check server status
echo -e "\n4. MySQL server status:"
echo "123456" | sudo -S systemctl status mysql 2>&1 | head -10 | grep -E 'Active:|Loaded:|Main PID:'

# Check if port 3306 is listening
echo -e "\n5. MySQL port (3306) status:"
ss -tuln 2>/dev/null | grep 3306 || netstat -tuln 2>/dev/null | grep 3306

echo -e "\n=========================================="

