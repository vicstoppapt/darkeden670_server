# Server Configuration Guide

## Configuration Files

Configuration files are located in `conf/`:

- `gameserver.conf` - Game server configuration
- `loginserver.conf` - Login server configuration
- `sharedserver.conf` - Shared server configuration

## Key Settings

### HomePath
```
HomePath : /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
```

This is the base path where the server looks for:
- `data/` - Game data files (.smp, .ssi, .bin)
- `script/` - Lua scripts
- `log/` - Log files

### Database Connection
```
DatabaseIP : 127.0.0.1
DatabaseUser : elcastle
DatabasePassword : elca005
DatabaseName : DARKEDEN
```

---

**Related:**
- [Server Startup Guide](SERVER_STARTUP_ORDER.md)
- [Update WorldDBInfo](../reference/UPDATE_WORLDDBINFO.md)

