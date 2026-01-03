# Login Server Debug Setup

## Changes Made

### 1. Packet Reception Logging
**File**: `LoginPlayer.cpp`
- **Line ~200-205**: Added debug output for every received packet
  - Shows: Packet name, ID, size, and player ID
  - Format: `RECV PACKET from [ID], [PacketName]([ID]) [size]/[total]`

### 2. Invalid Packet Detection
**File**: `LoginPlayer.cpp`
- **Line ~215-223**: Added detailed error logging when packet validation fails
  - Shows: Current player status, packet ID, and packet name
  - Format: `Invalid packet! Status=[X], PacketID=[Y], PacketName=[Z]`

### 3. Connection Logging
**File**: `LoginPlayerManager.cpp`
- **Line ~491**: Enabled connection logging (was commented out)
  - Shows: `NEW CONNECTION FROM [IP]:[PORT]`
- **Line ~514**: Added status logging when player status is set
  - Shows: `Player status set to LPS_BEGIN_SESSION: [status]`

### 4. Version Check Handler Logging
**File**: `CLVersionCheckHandler.cpp`
- **Line ~37**: Added debug output when version check is processed
  - Shows: Client version and player status

### 5. Login Handler Logging
**File**: `CLLoginHandler.cpp`
- **Line ~129**: Added debug output when login is processed
  - Shows: Login ID and player status

## What to Expect

When you rebuild and run the server, you'll see output like:

```
NEW CONNECTION FROM 172.22.45.117:xxxxx
Player status set to LPS_BEGIN_SESSION: 1
RECV PACKET from NONE, CLVersionCheck(XX) ...
CLVersionCheckHandler::execute - Client version: 20170326, Player Status: 1
RECV PACKET from NONE, CLLogin(XX) ...
CLLoginHandler::execute - Processing login for ID: test, Status: 1
```

If there's an invalid packet:
```
Invalid packet! Status=1, PacketID=XX, PacketName=SomePacket
```

## Next Steps

1. **Rebuild the login server**:
   ```bash
   cd server/dev-workstation
   # Rebuild loginserver
   ```

2. **Start Docker**:
   ```bash
   cd server/docker
   docker compose up
   ```

3. **Connect with client** and watch the logs

4. **Look for**:
   - Which packets are being received
   - What the player status is when packets arrive
   - Which packet (if any) is being rejected
   - Why the connection is closing

## Expected Packet Flow

1. Client connects → `NEW CONNECTION FROM ...`
2. Status set → `Player status set to LPS_BEGIN_SESSION: 1`
3. Client sends `CLVersionCheck` → `RECV PACKET ... CLVersionCheck`
4. Version check processed → `CLVersionCheckHandler::execute ...`
5. Client sends `CLLogin` → `RECV PACKET ... CLLogin`
6. Login processed → `CLLoginHandler::execute ...`

If any step fails, the debug output will show exactly where and why.

