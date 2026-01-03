#!/bin/bash
# Database Connection Diagnostic Script
# Run this and share all the output

echo "=========================================="
echo "DATABASE CONNECTION DIAGNOSTIC"
echo "=========================================="
echo ""

echo "1. Checking MySQL/MariaDB service status:"
echo "----------------------------------------"
sudo service mysql status 2>&1 || systemctl status mysql 2>&1 | head -10 || echo "Could not check MySQL status"
echo ""

echo "2. Checking if MySQL process is running:"
echo "----------------------------------------"
ps aux | grep mysql | grep -v grep || echo "No MySQL process found"
echo ""

echo "3. Testing database connection (127.0.0.1):"
echo "----------------------------------------"
mysql -h 127.0.0.1 -u elcastle -pelca005 DARKEDEN -e "SELECT 'Connection OK' as Status, VERSION() as MySQL_Version;" 2>&1
echo ""

echo "4. Testing database connection (localhost):"
echo "----------------------------------------"
mysql -h localhost -u elcastle -pelca005 DARKEDEN -e "SELECT 'Connection OK' as Status;" 2>&1
echo ""

echo "5. Checking MySQL socket location:"
echo "----------------------------------------"
mysql -u elcastle -pelca005 -e "SHOW VARIABLES LIKE 'socket';" 2>&1 | head -5
echo ""

echo "6. Checking current server processes:"
echo "----------------------------------------"
ps aux | grep -E 'loginserver|sharedserver|gameserver' | grep -v grep || echo "No server processes running"
echo ""

echo "7. Latest loginserver log (last 15 lines):"
echo "----------------------------------------"
tail -15 /mnt/c/games/DarkEdenv670/server/dev-workstation/log/loginserver.log 2>/dev/null || echo "No log file found"
echo ""

echo "8. Latest sharedserver log (last 15 lines):"
echo "----------------------------------------"
tail -15 /mnt/c/games/DarkEdenv670/server/dev-workstation/log/sharedserver.log 2>/dev/null || echo "No log file found"
echo ""

echo "9. Checking network ports:"
echo "----------------------------------------"
netstat -tuln 2>/dev/null | grep -E '9999|9977|3306' || ss -tuln 2>/dev/null | grep -E '9999|9977|3306' || echo "Could not check ports"
echo ""

echo "=========================================="
echo "DIAGNOSTIC COMPLETE"
echo "=========================================="

