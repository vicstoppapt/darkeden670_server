# DarkEden Server Startup Order

## ⚠️ CRITICAL: Startup Sequence

**You MUST start servers in this exact order:**

### 1. Login Server (FIRST)
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./loginserver -f ../conf/loginserver.conf
```

**Purpose:**
- Handles player authentication
- Manages server list
- Coordinates game server registration

**Port:** 9999 (TCP/UDP)

---

### 2. Shared Server (SECOND)
```bash
# In a new terminal
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./sharedserver -f ../conf/sharedserver.conf
```

**Purpose:**
- Manages guilds (creation, deletion, members)
- Handles friend system
- Cross-server data synchronization
- Resurrect location management

**Port:** 9977 (TCP)

**Dependencies:** Requires loginserver to be running first

---

### 3. Game Server (LAST)
```bash
# In a new terminal
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./gameserver -f ../conf/gameserver.conf
```

**Purpose:**
- Main game logic engine
- Handles all in-game activities (combat, NPCs, monsters, etc.)

**Ports:** 9998 (TCP), 9997 (UDP)

**Dependencies:** 
- Requires **loginserver** to be running (for player authentication)
- Requires **sharedserver** to be running (for guild/friend data)

---

## What Happens If You Start Gameserver Without Other Servers?

The gameserver **WILL start** but:
- It will keep trying to connect to loginserver/sharedserver in the background
- You'll see repeated connection error messages
- Player login will fail
- Guild features won't work
- The server will function partially but not properly

---

## Running All Servers

### Quick Start Scripts (if available):
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation

# Terminal 1
./start_loginserver.sh

# Terminal 2 (wait a few seconds)
./start_sharedserver.sh

# Terminal 3 (wait a few seconds)
./start_gameserver.sh
```

### Manual Start:
```bash
# Terminal 1 - Login Server
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./loginserver -f ../conf/loginserver.conf > ../log/loginserver.log 2>&1 &

# Terminal 2 - Shared Server (wait 5-10 seconds)
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./sharedserver -f ../conf/sharedserver.conf > ../log/sharedserver.log 2>&1 &

# Terminal 3 - Game Server (wait 5-10 seconds)
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./gameserver -f ../conf/gameserver.conf > ../log/gameserver.log 2>&1 &
```

---

## Log Output Behavior

After initialization completes, the gameserver will:
- Show all initialization messages (startup phase)
- Redirect stdout to `/dev/null` (reduces log noise)
- **Still show errors and warnings** via stderr/cerr

You'll see:
- ✅ All startup initialization messages
- ✅ Errors (cerr output)
- ✅ Warnings (cerr output)
- ❌ No verbose runtime info messages (reduced noise)

---

## Checking Server Status

```bash
# Check if all three servers are running
ps aux | grep -E 'loginserver|sharedserver|gameserver' | grep -v grep

# Check specific server logs
tail -f ../log/loginserver.log
tail -f ../log/sharedserver.log
tail -f ../log/gameserver.log
```

---

## Stopping Servers

**Stop in reverse order:**
1. Stop gameserver first (Ctrl+C)
2. Stop sharedserver
3. Stop loginserver last

Or kill all:
```bash
pkill -f gameserver
pkill -f sharedserver
pkill -f loginserver
```

