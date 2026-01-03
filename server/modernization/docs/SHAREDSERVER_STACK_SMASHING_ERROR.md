# SharedServer Stack Smashing Error

## Status
**INVESTIGATING** - Stack smashing detected error when sharedserver calls `GameServerManager::start()`

## Error Details
```
---------- Start SharedServer ---------
*** stack smashing detected ***: terminated
Aborted (core dumped)
```

## Location
The error occurs immediately after printing "---------- Start SharedServer ---------" in `SharedServer::start()`, when calling `g_pGameServerManager->start()`.

## Technical Details

1. **Thread Creation**: `GameServerManager::start()` inherits from `Thread::start()`, which calls `pthread_create()` to create a new thread
2. **Stack Protection**: Modern GCC/glibc uses stack canaries to detect buffer overflows
3. **Detection**: The stack canary is detected as corrupted, indicating a buffer overflow has occurred

## Possible Causes

1. **Buffer Overflow in Thread Startup**:
   - Buffer overflow in `GameServerManager::run()` initialization
   - Buffer overflow in fd_set operations (GameServerManager uses fd_set arrays)
   - Buffer overflow in string operations during thread startup

2. **Stack Size Issues**:
   - Default thread stack size might be too small for old code
   - Old code may have assumed larger default stack sizes

3. **Initialization Bug**:
   - Code running in the new thread that overflows a stack buffer
   - Issue in `processInputs()`, `processOutputs()`, or `select()` calls

## Files Involved
- `DK670_Source/server/dev-workstation/src/server/sharedserver/SharedServer.cpp` (line 204)
- `DK670_Source/server/dev-workstation/src/server/sharedserver/GameServerManager.cpp` (start() called, run() executed)
- `DK670_Source/server/dev-workstation/src/server/Thread.cpp` (Thread::start() creates thread)

## Investigation Steps Needed

1. **Debug with GDB**: Install gdb and get a stack trace:
   ```bash
   gdb ./sharedserver
   (gdb) run -f ../conf/sharedserver.conf
   (gdb) bt  # when it crashes
   ```

2. **Check Stack Size**: Verify default thread stack size:
   ```bash
   ulimit -s  # check stack size limit
   ```

3. **Check fd_set Usage**: Review GameServerManager's fd_set operations for buffer overflows

4. **Temporary Workaround**: Increase thread stack size:
   - May require modifying Thread creation or pthread attributes

## Current Status
- ZoneInfo table populated ✓
- MySQL authentication working ✓
- ResurrectLocationManager working ✓
- Stack smashing occurs during thread creation (blocking startup)

## Next Steps
1. Install gdb for debugging
2. Get stack trace to identify exact location of overflow
3. Fix buffer overflow or increase stack size as needed

