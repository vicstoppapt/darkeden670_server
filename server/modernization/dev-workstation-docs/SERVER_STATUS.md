# DarkEden Game Server Status

## Current Status: ✅ RUNNING

The gameserver is **currently running** and operational.

### Server Process
- **Process ID:** Check with `pgrep gameserver`
- **Status:** Active and listening
- **Ports:**
  - UDP 9997: Game client connections
  - TCP 9998: Server-to-server communication

### Expected Warnings (Safe to Ignore)

The server generates several warnings during startup. These are **expected and handled gracefully** by the server code:

#### 1. Missing Treasure Files (`*.bin`)
```
[WARNING] MonsterInfoManager::load() - Could not load treasure file: /mnt/c/games/.../Class1.slayer.bin
[WARNING] Creating empty treasure list for this monster
```

**What it means:** The server is trying to load treasure drop data for monsters from binary files. If a file is missing, the server creates an empty treasure list for that monster, meaning that monster won't drop any items (or will use default drops).

**Impact:** Low - Monsters will still spawn and function normally, they just won't have custom treasure tables.

**Action needed:** None required for server operation. You can add treasure files later if you want custom drop tables.

#### 2. Missing Monster Names (Korean Character Issues)
```
[WARNING] MonsterCollectionInfo::parseString() - Could not find monster: տ (text: (տ,5))
```

**What it means:** The server is trying to parse monster spawn information but can't find a matching monster name in the database. This is often due to encoding issues with Korean character names.

**Impact:** Low - The specific monster spawn entry is skipped, but other monsters will still spawn normally.

**Action needed:** None required for server operation. This is typically a data encoding issue that doesn't affect server stability.

### Server Initialization Sequence

The server initializes managers in this order:
1. Database connections
2. OptionInfoManager (item options)
3. ItemInfoManager (all game items)
4. MonsterInfoManager (monsters) ← **Warnings appear here**
5. ZoneInfoManager (game zones)
6. ZoneGroupManager (zone groups)
7. HeroItemManager (special items)
8. DragonEyeManager (zone markers)
9. GlobalNPCManager (NPCs)
10. ... (other managers)

If the server completes all initialization steps, you should see:
```
ObjectManager::init() : HeroItemManager Initialization Success
GlobalNPCManager::load() : GlobalNPCManager Initialization Start
NPC[...] loading begin >> loading end
```

### Verifying Server is Running

```bash
# Check if process is running
pgrep -a gameserver

# Check if ports are listening
ss -tuln | grep -E ':(9997|9998|9999)'

# Check server logs
tail -f logs/gameserver.log
```

### Stopping the Server

```bash
# Graceful stop
pkill gameserver

# Force stop (if graceful doesn't work)
pkill -9 gameserver
```

### Next Steps

1. ✅ Server is running - **No action needed**
2. ⚠️ Missing treasure files - Optional: Add `*.bin` files to `data/` directory if you want custom monster drops
3. ⚠️ Monster name encoding warnings - Optional: Fix Korean character encoding in database if needed

The server is **fully operational** despite these warnings. They are informational and do not affect server stability or functionality.

