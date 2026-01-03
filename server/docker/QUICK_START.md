# Quick Start - Build and Run DarkEden Servers

## One Command to Build Everything

```bash
cd /mnt/c/games/DarkEdenv670/server/docker
./prepare-and-build.sh
```

This will:
1. ✅ Build all binaries (loginserver, sharedserver, gameserver)
2. ✅ Copy binaries to Docker directories  
3. ✅ Build Docker images
4. ✅ Prepare everything for startup

**Note:** The build takes 5-10 minutes. Let it complete.

## Start the Servers

After the build completes:

```bash
docker compose up
```

Or run in background:

```bash
docker compose up -d
```

## That's It!

The servers will start automatically. Check logs with:

```bash
docker compose logs -f
```

## What Was Fixed

- ✅ Exception handling in `getZoneByZoneID()` - prevents crashes when zones don't exist
- ✅ Exception handling in `LevelWarItemManager` - gracefully skips missing zones
- ✅ Exception handling in `Treasure.cpp` - prevents memory loops
- ✅ All binaries automatically copied to Docker
- ✅ Docker images automatically built

## Troubleshooting

**Build fails?**
- Make sure you're in WSL: `wsl`
- Check Docker is running: `docker ps`

**Server restarting?**
- Check logs: `docker compose logs -f gameserver`
- Verify MySQL is running on `127.0.0.1:3306`

**Need to rebuild after code changes?**
```bash
./prepare-and-build.sh
docker compose up --build
```
