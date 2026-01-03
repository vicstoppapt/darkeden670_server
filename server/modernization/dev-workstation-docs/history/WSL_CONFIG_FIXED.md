# WSL Configuration - Fixed

## Your System Specs
- **Total Logical Processors:** 24 cores
- **Total Physical RAM:** ~32GB (33.7GB)
- **Current WSL CPU:** 24 cores
- **Current WSL Memory:** ~8GB

## Recommended WSL Configuration

### Optimal Settings (Current Config)
```ini
[wsl2]
processors=20    # Leave 4 cores for Windows
memory=12GB      # Leave ~20GB for Windows
nestedVirtualization=true
```

### Conservative Settings (if Windows feels slow)
```ini
[wsl2]
processors=16    # Leave 8 cores for Windows
memory=8GB       # Leave ~24GB for Windows
nestedVirtualization=true
```

### Aggressive Settings (if you don't mind Windows being slower)
```ini
[wsl2]
processors=22    # Leave only 2 cores for Windows
memory=16GB      # Leave ~16GB for Windows
nestedVirtualization=true
```

## To Apply

1. **Shutdown WSL:**
   ```powershell
   wsl --shutdown
   ```

2. **Restart WSL terminal**

3. **Verify:**
   ```bash
   nproc          # Should show 20
   free -h        # Should show ~12GB total memory
   ```

## Notes

- **20 processors** is a good balance - gives WSL plenty of power while keeping Windows responsive
- **12GB memory** is safe with 32GB total - leaves plenty for Windows
- The gameserver's 100% CPU usage during initialization is **normal** - it's single-threaded during startup
- Once initialization completes, CPU usage should drop significantly

