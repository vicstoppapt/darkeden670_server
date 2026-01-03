# DarkEden v670 - Quick Start Guide

## One-Command Setup

To build everything and prepare for Docker, simply run:

```bash
cd /mnt/c/games/DarkEdenv670/server/docker
./prepare-and-build.sh
```

This script will:
1. ✅ Build all server binaries (loginserver, sharedserver, gameserver)
2. ✅ Copy binaries to Docker directories
3. ✅ Build Docker images
4. ✅ Prepare everything for startup

## Start the Servers

After the build completes, start all servers:

```bash
docker compose up
```

Or run in background (detached mode):

```bash
docker compose up -d
```

## View Logs

```bash
# All servers
docker compose logs -f

# Specific server
docker compose logs -f gameserver
docker compose logs -f loginserver
docker compose logs -f sharedserver
```

## Stop the Servers

```bash
docker compose down
```

## Rebuild After Code Changes

If you modify the source code, run the prepare script again:

```bash
./prepare-and-build.sh
docker compose up --build
```

## Troubleshooting

### Binaries not found
- Make sure you've run `./prepare-and-build.sh` first
- Check that binaries exist in `server/dev-workstation/bin/`

### Docker build fails
- Make sure Docker is running: `docker ps`
- Check Docker logs: `docker compose logs`

### Server restarting
- Check logs: `docker compose logs -f gameserver`
- Verify MySQL is running and accessible on `127.0.0.1:3306`

