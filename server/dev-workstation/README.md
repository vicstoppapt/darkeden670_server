# DarkEden Server - Dev Workstation

This directory contains the server source code, data files, scripts, and configuration files for local WSL development.

## Directory Structure

```
dev-workstation/
├── src/          # Source code (from VM - EUC-KR encoding with Korean comments)
├── bin/          # Compiled executables (created during build)
│   ├── gameserver
│   ├── loginserver
│   └── sharedserver
├── lib/          # Static libraries (.a files - created during build)
├── data/         # Game data files (zones, items, etc.)
├── script/       # Lua scripts (zone scripts, skill scripts)
├── conf/         # Configuration files (for local WSL development)
│   ├── gameserver.conf
│   ├── loginserver.conf
│   └── sharedserver.conf
├── log/          # Runtime log files (created at runtime)
├── temp/         # Temporary files (created at runtime)
├── start_loginserver.sh   # Start login server
├── start_sharedserver.sh  # Start shared server
└── start_gameserver.sh    # Start game server
```

## Source Code Encoding

The source code files are in **EUC-KR encoding** and contain Korean comments/text. This is the original encoding from the Korean development team and is intentional, not corrupted.

## Build Output

After building, these directories will be created/populated:
- `bin/` - Compiled executables (gameserver, loginserver, sharedserver)
- `lib/` - Static libraries (.a files)

## Configuration Files

### Local WSL Development (this directory)

Config files in `conf/` are configured for local WSL development with paths:
- `HomePath: /mnt/c/games/DarkEdenv670/server/dev-workstation`
- `DataPath: /mnt/c/games/DarkEdenv670/server/dev-workstation/data`
- `ScriptPath: /mnt/c/games/DarkEdenv670/server/dev-workstation/script`

### Docker Deployment

For Docker deployment, separate config files are in `../docker/*/conf/` with paths:
- `HomePath: /home/darkeden/vs`
- `DataPath: /home/darkeden/vs/data`
- `ScriptPath: /home/darkeden/vs/script`

## Building the Server

**Note:** Build tools (g++, make, etc.) must be installed on your WSL system, not in this directory.

### Install Build Dependencies

```bash
sudo apt-get update
sudo apt-get install -y build-essential g++ make libmariadb-dev libmariadb-dev-compat \
    libxerces-c-dev lua5.1 liblua5.1-0-dev libicu-dev libcurl4-openssl-dev \
    zlib1g-dev libssl-dev pkg-config
```

### Build Commands

```bash
cd src

# Build all servers
make all

# Or build individually
make allloginserver
make allsharedserver
make allgameserver
```

Build outputs will be in `../bin/` and `../lib/`.

## Starting Servers (Local WSL)

Start servers in order:

1. **Login Server** (first):
   ```bash
   ./start_loginserver.sh
   ```

2. **Shared Server** (second):
   ```bash
   ./start_sharedserver.sh
   ```

3. **Game Server** (last):
   ```bash
   ./start_gameserver.sh
   ```

Or start manually:
```bash
./bin/loginserver -f conf/loginserver.conf
./bin/sharedserver -f conf/sharedserver.conf
./bin/gameserver -f conf/gameserver.conf
```

## Docker Deployment

For Docker deployment, see `../docker/README.md`.

The Docker images use `/home/darkeden/vs` as the base path and do NOT include `src/` directory.
