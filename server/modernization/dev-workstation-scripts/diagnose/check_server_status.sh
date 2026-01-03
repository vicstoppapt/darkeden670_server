#!/bin/bash
# Check status of Login and Shared Servers

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
LOG_DIR="$PROJECT_ROOT/log"

echo "=========================================="
echo "DARKEDEN SERVER STATUS CHECK"
echo "=========================================="
echo ""

# Check Login Server
echo "1. LOGIN SERVER STATUS:"
echo "----------------------------------------"
LOGIN_PID=$(ps aux | grep -E "./loginserver.*-f" | grep -v grep | grep -v bash | awk '{print $2}' | head -1)
if [ -n "$LOGIN_PID" ]; then
    echo "✓ Loginserver is RUNNING"
    echo "  PID: $LOGIN_PID"
    ps -p $LOGIN_PID -o pid,user,start,time,command --no-headers 2>/dev/null | awk '{print "  Started: "$3" "$4" | CPU Time: "$5}'
    
    # Check port
    if netstat -tuln 2>/dev/null | grep -q ":9999" || ss -tuln 2>/dev/null | grep -q ":9999"; then
        echo "  Port 9999: LISTENING"
    else
        echo "  Port 9999: NOT LISTENING"
    fi
    
    # Last log entries
    if [ -f "$LOG_DIR/loginserver.log" ]; then
        echo "  Last log entries:"
        tail -3 "$LOG_DIR/loginserver.log" 2>/dev/null | sed 's/^/    /' | tail -3
    fi
else
    echo "✗ Loginserver is NOT RUNNING"
fi
echo ""

# Check Shared Server
echo "2. SHARED SERVER STATUS:"
echo "----------------------------------------"
SHARED_PID=$(ps aux | grep -E "./sharedserver.*-f" | grep -v grep | grep -v bash | awk '{print $2}' | head -1)
if [ -n "$SHARED_PID" ]; then
    echo "✓ Sharedserver is RUNNING"
    echo "  PID: $SHARED_PID"
    ps -p $SHARED_PID -o pid,user,start,time,command --no-headers 2>/dev/null | awk '{print "  Started: "$3" "$4" | CPU Time: "$5}'
    
    # Check port
    if netstat -tuln 2>/dev/null | grep -q ":9977" || ss -tuln 2>/dev/null | grep -q ":9977"; then
        echo "  Port 9977: LISTENING"
    else
        echo "  Port 9977: NOT LISTENING"
    fi
    
    # Last log entries
    if [ -f "$LOG_DIR/sharedserver.log" ]; then
        echo "  Last log entries:"
        tail -3 "$LOG_DIR/sharedserver.log" 2>/dev/null | sed 's/^/    /' | tail -3
    fi
else
    echo "✗ Sharedserver is NOT RUNNING"
fi
echo ""

# Check Game Server
echo "3. GAME SERVER STATUS:"
echo "----------------------------------------"
GAME_PID=$(ps aux | grep -E "./gameserver.*-f" | grep -v grep | grep -v bash | awk '{print $2}' | head -1)
if [ -n "$GAME_PID" ]; then
    echo "✓ Gameserver is RUNNING"
    echo "  PID: $GAME_PID"
    ps -p $GAME_PID -o pid,user,start,time,command --no-headers 2>/dev/null | awk '{print "  Started: "$3" "$4" | CPU Time: "$5}'
else
    echo "✗ Gameserver is NOT RUNNING"
fi
echo ""

# Summary
echo "=========================================="
echo "SUMMARY:"
echo "=========================================="
if [ -n "$LOGIN_PID" ] && [ -n "$SHARED_PID" ]; then
    echo "✓ Both Login and Shared servers are running"
    echo "  Ready to start Game Server"
elif [ -n "$LOGIN_PID" ]; then
    echo "⚠ Only Login Server is running"
    echo "  Start Shared Server next"
elif [ -n "$SHARED_PID" ]; then
    echo "⚠ Only Shared Server is running"
    echo "  Start Login Server first!"
else
    echo "✗ No servers running"
    echo "  Start Login Server first, then Shared Server"
fi
echo ""

