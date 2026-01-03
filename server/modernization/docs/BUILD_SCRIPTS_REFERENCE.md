# Build Scripts Reference

**Date:** December 21, 2025

## Available Build Scripts

All build scripts are located in `/mnt/c/games/DarkEdenv670/DK670_Source/server/`

### Main Build Scripts

1. **`build.sh`** - Build all servers
   - Usage: `./build.sh [target] [verbose]`
   - Targets: `all`, `allloginserver`, `allgameserver`, `allsharedserver`
   - Example: `./build.sh all verbose`

2. **`build_loginserver.sh`** - Build only loginserver
   - Usage: `./build_loginserver.sh`
   - Builds: Core → LoginServerPackets → loginserver

3. **`build_sharedserver.sh`** - Build only sharedserver
   - Usage: `./build_sharedserver.sh`
   - Builds: Core → SharedServerPackets → sharedserver

4. **`build_gameserver.sh`** - Build only gameserver
   - Usage: `./build_gameserver.sh`
   - Builds: Core → GameServerPackets → gameserver

## Build Configuration

- **No parallel jobs flag**: All scripts use make's default (single-threaded) to be safe for all machines
- **Clean builds**: All scripts run `make clean` before building
- **Error handling**: Scripts exit with error code if any step fails

## Build Order

When building all servers, the recommended order is:
1. Core libraries (built automatically by each script)
2. LoginServerPackets / SharedServerPackets / GameServerPackets
3. Server binaries

## Output Location

All binaries are built to: `dev-workstation/bin/`
- `loginserver`
- `sharedserver`
- `gameserver`

## Notes

- Build scripts do NOT use `-j` flag for parallel compilation
- This ensures compatibility with all machines, regardless of CPU cores
- Builds will be slower but more reliable across different systems

