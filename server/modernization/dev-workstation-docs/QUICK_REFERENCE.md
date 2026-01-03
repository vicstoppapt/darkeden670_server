# Quick Reference Guide

Quick access to common tasks and information.

## 🚀 Server Operations

### Build Server
```bash
cd server/dev-workstation
./scripts/build/build.sh all
# Or with parallel compilation:
cd src/server/gameserver && make -j8
```

### Start Servers
```bash
# Terminal 1
./scripts/start/start_loginserver.sh

# Terminal 2 (wait 5 seconds)
./scripts/start/start_sharedserver.sh

# Terminal 3 (wait 5 seconds)
./scripts/start/start_gameserver.sh
```

### Check Status
```bash
./scripts/diagnose/check_server_status.sh
```

### View Logs
```bash
tail -f log/loginserver.log
tail -f log/sharedserver.log
tail -f log/gameserver.log
tail -f bin/ExceptionTrace.log  # Exception stack traces
```

## 🧹 Maintenance

### Clean Logs
```bash
./scripts/maintenance/cleanup_logs.sh
```

### Clean Build Artifacts
```bash
cd src/server/gameserver && make clean
```

## 🐛 Debugging

### Start GDB
```bash
./scripts/debug/gdb_gameserver.sh
```

### View Exception Traces
```bash
cat bin/ExceptionTrace.log
```

## 📚 Documentation

- **[Modernization Complete](MODERNIZATION_COMPLETE.md)** - Full modernization documentation
- **[File Types](FILE_TYPES.md)** - Understanding file types
- **[Build Guide](guides/BUILD.md)** - Build instructions
- **[Server Startup](guides/SERVER_STARTUP_ORDER.md)** - Startup sequence

## ⚙️ Configuration

### Server Config Files
- `conf/gameserver.conf` - Game server configuration
- `conf/loginserver.conf` - Login server configuration
- `conf/sharedserver.conf` - Shared server configuration

### Database Connection
- Configured in `WorldDBInfo` table
- See [Database Reference](reference/DATABASE_ANALYSIS.md)

## 🔧 Common Issues

### Server Crashes
- Check `bin/ExceptionTrace.log` for stack traces
- Check `log/gameserver.log` for error messages
- Use GDB: `./scripts/debug/gdb_gameserver.sh`

### Build Errors
- Run `make clean` first
- Check compiler version (GCC 4.1.1)
- See [Build Guide](guides/BUILD.md)

### Database Errors
- Check MySQL connection: `./scripts/diagnose/check_mysql_connection.sh`
- Verify database exists
- See [Database Reference](reference/DATABASE_ANALYSIS.md)

---

**Last Updated:** December 2024

