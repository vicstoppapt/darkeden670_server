#!/bin/bash
# GDB Helper Script for GameServer Debugging
# Usage: ./scripts/debug/gdb_gameserver.sh

cd /mnt/c/games/DarkEdenv670/server/dev-workstation/bin

# Check if .gdbinit exists, create if not
if [ ! -f .gdbinit ]; then
    echo "Creating .gdbinit file..."
    cat > .gdbinit << 'EOF'
# GDB Configuration for DarkEden GameServer
set print pretty on
set print elements 0
directory /mnt/c/games/DarkEdenv670/server/dev-workstation/src
set args -f ../conf/gameserver.conf
set logging file gdb_trace.log
set logging on
break handleUnexpectedException
break handleUnhandledException
define fulltrace
    thread apply all bt full
end
EOF
fi

# Create user GDB config directory if it doesn't exist
USER_GDB_CONFIG="$HOME/.config/gdb"
if [ ! -d "$USER_GDB_CONFIG" ]; then
    mkdir -p "$USER_GDB_CONFIG"
fi

# Add safe path to user GDB config
USER_GDBINIT="$USER_GDB_CONFIG/gdbinit"
SAFE_PATH="/mnt/c/games/DarkEdenv670/server/dev-workstation/bin"

if [ ! -f "$USER_GDBINIT" ] || ! grep -q "add-auto-load-safe-path.*$SAFE_PATH" "$USER_GDBINIT" 2>/dev/null; then
    echo "Adding safe path to user GDB config: $USER_GDBINIT"
    echo "add-auto-load-safe-path $SAFE_PATH" >> "$USER_GDBINIT"
    echo "set auto-load safe-path /" >> "$USER_GDBINIT"
fi

echo "Starting GDB with gameserver..."
echo "Use 'fulltrace' command to see all thread backtraces"
echo "Use 'exctrace' command to see exception details"
echo ""

# Use -x to explicitly source the .gdbinit file (works even if auto-load is disabled)
gdb -x .gdbinit ./gameserver

