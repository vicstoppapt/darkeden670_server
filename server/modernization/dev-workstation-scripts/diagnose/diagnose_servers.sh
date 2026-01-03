#!/bin/bash
# Detailed server diagnostics

echo "=========================================="
echo "SERVER DIAGNOSTICS"
echo "=========================================="
echo ""

echo "1. Process Check:"
echo "----------------------------------------"
LOGIN_PID=$(pgrep -f loginserver | grep -v grep | head -1)
SHARED_PID=$(pgrep -f sharedserver | grep -v grep | head -1)
GAME_PID=$(pgrep -f gameserver | grep -v grep | head -1)

echo "Login Server PID: ${LOGIN_PID:-NOT FOUND}"
echo "Shared Server PID: ${SHARED_PID:-NOT FOUND}"
echo "Game Server PID: ${GAME_PID:-NOT FOUND}"
echo ""

if [ -n "$LOGIN_PID" ]; then
    echo "Login Server Details:"
    ps -fp $LOGIN_PID 2>/dev/null | tail -1
fi

if [ -n "$SHARED_PID" ]; then
    echo "Shared Server Details:"
    ps -fp $SHARED_PID 2>/dev/null | tail -1
fi

if [ -n "$GAME_PID" ]; then
    echo "Game Server Details:"
    ps -fp $GAME_PID 2>/dev/null | tail -1
fi
echo ""

echo "2. Port Check:"
echo "----------------------------------------"
ss -tuln 2>/dev/null | grep -E '9999|9977|9998|9997' || echo "No ports listening"
echo ""

echo "3. Recent Log Errors:"
echo "----------------------------------------"
grep -i 'error\|exception\|terminate\|crash' log/loginserver.log 2>/dev/null | tail -3
grep -i 'error\|exception\|terminate\|crash' log/sharedserver.log 2>/dev/null | tail -3
grep -i 'error\|exception\|terminate\|crash' log/gameserver.log 2>/dev/null | tail -3
echo ""

echo "4. Last Log Entries:"
echo "----------------------------------------"
echo "Login Server:"
tail -2 log/loginserver.log 2>/dev/null || echo "  No log file"
echo "Shared Server:"
tail -2 log/sharedserver.log 2>/dev/null || echo "  No log file"
echo "Game Server:"
tail -2 log/gameserver.log 2>/dev/null || echo "  No log file"
echo ""

echo "5. MySQL Connection Test:"
echo "----------------------------------------"
mysql -h 127.0.0.1 -u elcastle -pelca005 DARKEDEN -e "SELECT 'OK' as Status;" 2>&1 | grep -v Warning || echo "Connection failed"
echo ""

