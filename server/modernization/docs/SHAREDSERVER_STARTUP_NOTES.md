# SharedServer Startup Notes

**Important:** Use the correct executable!

## Correct Command

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation/bin
./sharedserver -f ../conf/sharedserver.conf
```

**NOT:**
```bash
./loginserver -f ../conf/sharedserver.conf  # WRONG!
```

---

## Tables Needed by SharedServer

Based on code analysis, sharedserver needs:

### Required Tables:
1. ✅ `WorldDBInfo` - Database connection info (exists)
2. ✅ `GameServerInfo` - Game server information (exists)
3. ✅ `GameServerGroupInfo` - Game server groups (exists)
4. ✅ `WorldInfo` - World information (created - has data)
5. ⏳ Other tables (will discover as errors appear)

### Data Requirements:
- `WorldInfo` table needs at least one row (ID=1 exists ✅)
- `GameServerGroupInfo` needs data for WorldID 1 (exists ✅)
- `GameServerInfo` needs data (exists ✅)

---

## NoSuchElementException

This exception can occur if:
1. A manager tries to get data that doesn't exist in memory
2. Missing table data (but tables exist)
3. Code tries to access a WorldID/GroupID that has no data

---

## Next Steps

1. **Run the correct command**: `./sharedserver -f ../conf/sharedserver.conf`
2. **Check the error message** - it should be more specific
3. **Create missing tables/data** as needed

