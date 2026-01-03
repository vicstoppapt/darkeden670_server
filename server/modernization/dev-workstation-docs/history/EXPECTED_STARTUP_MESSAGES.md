# Expected Server Startup Messages

This document lists the **final messages** you should see in the logs when each server successfully completes initialization and starts running.

## Game Server (gameserver)

**Final messages in order:**
1. `>>> ALL INITIALIZATIONS ARE COMPLETED SUCCESSFULLY.`
2. `>>> STARTING ClientManager->start() INFINITE LOOP...`
3. `>>> GAME SERVER STARTED - Runtime mode (errors/warnings only)`
4. `Game Server Started` (log message to log file)

**After this point:**
- stdout is redirected to `/dev/null` (only errors/warnings via stderr will show)
- `g_pClientManager->start()` is called, which blocks in an infinite loop
- Server is fully running and accepting connections

**If you see these messages in the log, the game server started successfully!**

---

## Shared Server (sharedserver)

**Final messages in order:**
1. `---------- Start SharedServer ---------` (from `SharedServer::start()`)
2. `>>> Shared Server started, waiting for threads...` (from `main.cpp`, if code after start() executes)

**After this point:**
- `g_pHeartbeatManager->start()` is called, which calls `run()` directly
- `HeartbeatManager::run()` has a `while(true)` loop with `usleep(100)`, so it blocks forever
- `GameServerManager` runs in a separate thread with its own `while(true)` loop
- Server is fully running and accepting connections on port 9977

**Note:** If you see `---------- Start SharedServer ---------` and the process stays running, the server started successfully. The message `>>> Shared Server started, waiting for threads...` should only appear if `start()` returns unexpectedly.

---

## Login Server (loginserver)

**Final messages:**
1. `Login Server Start` (log message to log file)

**After this point:**
- `g_pLoginServer->start()` is called, which starts `ClientManager`
- `ClientManager::start()` calls `run()` directly, which blocks in an infinite loop
- Server is fully running and accepting connections on ports 9999 (TCP/UDP)

**If you see `Login Server Start` in the log and the process stays running, the login server started successfully!**

---

## How to Verify Server Status

### Check Logs for Final Messages:

```bash
# Game Server
tail -50 log/gameserver.log | grep -E "ALL INITIALIZATIONS|GAME SERVER STARTED|Runtime mode"

# Shared Server  
tail -20 log/sharedserver.log | grep -E "Start SharedServer|Shared Server started"

# Login Server
tail -20 log/loginserver.log | grep -E "Login Server Start"
```

### Check if Servers are Running:

```bash
# Check processes
ps aux | grep -E 'loginserver|sharedserver|gameserver' | grep -v grep | grep -v bash

# Check ports
ss -tuln | grep -E '9999|9977|9998|9997'
```

### Expected Port Listening:

- **Login Server:** Port 9999 (TCP and UDP)
- **Shared Server:** Port 9977 (TCP)
- **Game Server:** Port 9998 (TCP), Port 9997 (UDP)

---

## Troubleshooting

If you **don't see** the final messages:
- Server may have crashed during initialization
- Check for error messages in the log files
- Check `log/instant.log` for immediate crash logs

If you **see** the final messages but the server **isn't running**:
- Check if the process is still alive: `ps aux | grep [server_name]`
- Check for segmentation faults or other crashes: `dmesg | tail -20`
- Check system resources: `free -h` and `df -h`

