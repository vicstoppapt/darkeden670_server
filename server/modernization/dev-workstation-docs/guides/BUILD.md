# DarkEden v670 Server - Build Guide

## 🚀 Quick Build

The easiest way to build the server is using the automated build script:

```bash
cd dev-workstation
../scripts/build/build.sh all
```

This script automates:
1. ✅ Makefile updates for Ubuntu 24
2. ✅ Dependency issue fixes
3. ✅ Clean previous builds
4. ✅ Build all server components
5. ✅ Error handling and reporting

## 📋 Build Script Usage

### Basic Usage

```bash
# Build all servers
../scripts/build/build.sh all

# Build specific server (using individual scripts)
../scripts/build/build_loginserver.sh
../scripts/build/build_sharedserver.sh
../scripts/build/build_gameserver.sh
```

### Advanced Usage

```bash
# Build with verbose output
../scripts/build/build.sh all verbose

# Build specific server
../scripts/build/build_loginserver.sh
../scripts/build/build_sharedserver.sh
../scripts/build/build_gameserver.sh
```

### Build Scripts

- `scripts/build/build.sh` - Build all servers (loginserver, gameserver, sharedserver)
- `scripts/build/build_loginserver.sh` - Build only login server
- `scripts/build/build_gameserver.sh` - Build only game server
- `scripts/build/build_sharedserver.sh` - Build only shared server

## 🛠️ Manual Build

### Prerequisites

1. **Compiler:** GCC 4.1.1 or compatible (included in `soft/gcc-4.1.1/`)
2. **Libraries:** Xerces-C (included in `xerces-c/`)
3. **Dependencies:** Standard build tools (make, etc.)

### Build Steps

1. **Navigate to source directory:**
```bash
cd src/server/loginserver  # or gameserver, sharedserver
```

2. **Compile:**
```bash
make -j16  # Use -j16 for faster parallel compilation
```

3. **Find executables:**
```bash
# After build, executables are in:
../bin/loginserver
../bin/gameserver
../bin/sharedserver
```

## 🔧 Build Options

### Parallel Compilation

Use `-j16` flag for faster compilation:
```bash
make -j16
```

This uses 16 parallel jobs, significantly speeding up the build process.

### Clean Build

```bash
make clean
make -j16
```

### Verbose Output

```bash
make VERBOSE=1
```

## ⚠️ Common Build Issues

### Missing Dependencies

If you see errors about missing headers or libraries:
1. Check that `xerces-c/` directory exists
2. Verify GCC 4.1.1 is available
3. Check `Makefile` paths are correct

### Compilation Errors

See [FILE_TYPES.md](../FILE_TYPES.md) for understanding the build process and file types.

## 📊 Build Output

After successful build:
- `bin/loginserver` - Login server executable
- `bin/gameserver` - Game server executable
- `bin/sharedserver` - Shared server executable
- `lib/*.a` - Static libraries

---

**Related:** [FILE_TYPES.md](../FILE_TYPES.md) | [Server Startup Guide](SERVER_STARTUP_ORDER.md)
