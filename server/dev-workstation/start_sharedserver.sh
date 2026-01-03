#!/bin/bash
# Start Shared Server (Local WSL)
cd "$(dirname "$0")"
./bin/sharedserver -f conf/sharedserver.conf

