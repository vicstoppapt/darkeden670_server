# WSL Performance Optimization Guide

## Current Status
- **WSL Available CPUs:** 24 cores (limited by default)
- **Total System CPUs:** 144 threads (Ultra 9 processor)
- **Gameserver CPU Usage:** ~100% during initialization

## Problem
WSL2 by default limits CPU cores and memory. With an Ultra 9 processor, you should allocate more resources to WSL for better performance.

## Solution: Configure .wslconfig

The `.wslconfig` file has been created at: `C:\Users\Victor Stoppa\.wslconfig`

### Configuration Applied:
- **Processors:** 72 cores (half of your 144 threads)
- **Memory:** 8GB (adjust if you have more/less RAM)
- **Nested Virtualization:** Enabled

### To Apply Changes:

1. **Restart WSL:**
   ```powershell
   # In PowerShell (as Administrator)
   wsl --shutdown
   ```

2. **Restart your WSL terminal/distribution**

3. **Verify CPU allocation:**
   ```bash
   nproc
   # Should show 72 instead of 24
   ```

### Adjust Settings if Needed:

Edit `C:\Users\Victor Stoppa\.wslconfig` and adjust:

- **Processors:** 
  - Conservative: 36-48 cores
  - Balanced: 72 cores (current)
  - Aggressive: 96+ cores (may cause Windows slowdown)
  
- **Memory:**
  - If you have 32GB+ RAM: Use `memory=16GB`
  - If you have 16GB RAM: Use `memory=6GB` or `memory=8GB`
  - If you have 8GB RAM: Use `memory=4GB`

### After Restart, Check:

```bash
# CPU cores
nproc

# Memory
free -h

# Verify gameserver performance
top -bn1 | grep gameserver
```

## Note About High CPU Usage

The gameserver using 100% CPU during initialization is **normal** for this old game engine. It's:
- Loading thousands of game objects
- Initializing zones and maps
- Setting up monster AI directives
- Loading scripts and quests

Once initialization completes (1-2 minutes), CPU usage should drop to normal levels (<10%).

## Additional Optimization (Optional)

If CPU usage remains high after initialization:

1. **Check if it's stuck in initialization:**
   ```bash
   tail -f log/gameserver.log | grep -E "Runtime|INFINITE|ERROR"
   ```

2. **Reduce game server threads** (if configurable in gameserver.conf)

3. **Limit specific resource-intensive processes**

