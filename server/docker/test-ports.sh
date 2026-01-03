#!/bin/bash
# DarkEden v670 - Port Connectivity Test Script (WSL/Linux)
# Tests connectivity from WSL to Docker containers

echo "========================================"
echo "DarkEden v670 - Port Connectivity Test"
echo "========================================"
echo ""

# Get WSL IP
WSL_IP=$(hostname -I | awk '{print $1}')
echo "WSL IP: $WSL_IP"
echo ""

# Test ports
echo "Testing ports from WSL..."
echo ""

# Login Server TCP
echo -n "Testing Login Server (TCP) on 127.0.0.1:9999... "
if nc -zv -w 2 127.0.0.1 9999 2>&1 | grep -q "succeeded"; then
    echo "[OK]"
else
    echo "[FAILED]"
fi

# Login Server UDP (UDP is harder to test)
echo -n "Testing Login Server (UDP) on 127.0.0.1:9999... "
if ss -uln | grep -q ":9999"; then
    echo "[OK - Port is listening]"
else
    echo "[FAILED - Port not listening]"
fi

# Game Server TCP
echo -n "Testing Game Server (TCP) on 127.0.0.1:9998... "
if nc -zv -w 2 127.0.0.1 9998 2>&1 | grep -q "succeeded"; then
    echo "[OK]"
else
    echo "[FAILED]"
fi

# Game Server UDP
echo -n "Testing Game Server (UDP) on 127.0.0.1:9997... "
if ss -uln | grep -q ":9997"; then
    echo "[OK - Port is listening]"
else
    echo "[FAILED - Port not listening]"
fi

# Shared Server TCP
echo -n "Testing Shared Server (TCP) on 127.0.0.1:9977... "
if nc -zv -w 2 127.0.0.1 9977 2>&1 | grep -q "succeeded"; then
    echo "[OK]"
else
    echo "[FAILED]"
fi

echo ""
echo "========================================"
echo "Port Status Summary:"
echo "========================================"
ss -tuln | grep -E '9999|9998|9997|9977' | while read line; do
    echo "$line"
done

echo ""
echo "========================================"
echo "Client Connection Information:"
echo "========================================"
echo "Login Server: $WSL_IP:9999 (TCP/UDP)"
echo "Game Server:  $WSL_IP:9998 (TCP)"
echo "Game Server:  $WSL_IP:9997 (UDP)"
echo "Shared Server: $WSL_IP:9977 (TCP)"
echo ""

