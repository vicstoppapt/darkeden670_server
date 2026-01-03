# DarkEden v670 - Build Scripts Guide

## Individual Server Build Scripts

You can now build each server separately without rebuilding everything:

### Available Build Scripts

1. **`build-loginserver.sh`** - Builds only the login server
2. **`build-sharedserver.sh`** - Builds only the shared server  
3. **`build-gameserver.sh`** - Builds only the game server (already existed)

## Usage

### Build Login Server Only

```bash
cd /mnt/c/games/DarkEdenv670/server/docker
./build-loginserver.sh
```

This will:
1. Build the loginserver binary locally
2. Copy it to `docker/loginserver/` directory
3. Build the Docker image for loginserver
4. Verify the image was created

### Build Shared Server Only

```bash
cd /mnt/c/games/DarkEdenv670/server/docker
./build-sharedserver.sh
```

This will:
1. Build the sharedserver binary locally
2. Copy it to `docker/sharedserver/` directory
3. Build the Docker image for sharedserver
4. Verify the image was created

### Build Game Server Only

```bash
cd /mnt/c/games/DarkEdenv670/server/docker
./build-gameserver.sh
```

## What Each Script Does

### Build Process

1. **Check Environment**: Verifies WSL/Linux and build tools are available
2. **Build Dependencies**: 
   - Core library (if not already built)
   - Server-specific packet libraries (if needed)
   - Database libraries (if needed)
3. **Build Binary**: Compiles the server binary
4. **Copy to Docker Context**: Copies binary to the appropriate Docker directory
5. **Build Docker Image**: Creates the Docker runtime image
6. **Verify**: Confirms the image was created successfully

### Dependencies Built Automatically

- **Core Library** (`libCore.a`) - Required by all servers
- **Database Libraries** - Required by all servers
- **LoginServerPackets** - Only for loginserver
- **SharedServerPackets** - Only for sharedserver
- **GameServerPackets** - Only for gameserver

## Starting Individual Servers

After building, you can start individual servers:

```bash
# Start only loginserver
docker compose up loginserver

# Start only sharedserver
docker compose up sharedserver

# Start only gameserver
docker compose up gameserver

# Start all servers
docker compose up
```

## Rebuilding After Code Changes

When you modify server code:

1. **For Login Server changes**:
   ```bash
   ./build-loginserver.sh
   docker compose up loginserver
   ```

2. **For Shared Server changes**:
   ```bash
   ./build-sharedserver.sh
   docker compose up sharedserver
   ```

3. **For Game Server changes**:
   ```bash
   ./build-gameserver.sh
   docker compose up gameserver
   ```

## Troubleshooting

### Build Fails

- **Check dependencies**: Make sure Core library and database libraries are built
- **Check paths**: Verify you're in the correct directory
- **Check permissions**: Scripts should be executable (`chmod +x *.sh`)

### Binary Not Found

- Scripts check for binaries in `dev-workstation/bin/`
- If binary is missing, the build step failed - check build output

### Docker Image Not Found

- Verify Docker is running: `docker ps`
- Check build output for errors
- Try building with verbose output: `docker compose build --progress=plain loginserver`

## Quick Reference

| Server | Script | Binary Location | Docker Context |
|--------|-------|----------------|------------|
| Login | `build-loginserver.sh` | `dev-workstation/bin/loginserver` | `docker/loginserver/` |
| Shared | `build-sharedserver.sh` | `dev-workstation/bin/sharedserver` | `docker/sharedserver/` |
| Game | `build-gameserver.sh` | `dev-workstation/bin/gameserver` | `docker/gameserver/` |

## Notes

- Scripts automatically detect if dependencies are already built and skip them
- Use `make clean` manually if you need a full rebuild
- Docker images are built with `--no-cache` to ensure fresh builds
- All scripts use parallel builds (`-j$(nproc)`) for faster compilation

