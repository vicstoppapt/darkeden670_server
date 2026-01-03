# Missing Tables Status - Loginserver

**Date:** December 25, 2025  
**Status:** Creating tables as errors appear

---

## ✅ Tables Created So Far

1. **ZoneGroupInfo** ✅
   - Created: `create_zonegroupinfo_table.sql`
   - Status: Created in database
   - Purpose: Zone group mapping for loginserver

2. **NonPKServerList** ✅
   - Created: `create_nonpkserverlist_table.sql`
   - Status: Created in database
   - Purpose: Non-PK server configuration (optional, can be empty)

3. **ZoneInfo** ✅
   - Created: `create_zoneinfo_table.sql`
   - Status: Created in database
   - Purpose: Zone information for loginserver

---

## 📋 Next Steps

1. **Test loginserver again** - It should progress past ZoneGroupInfo error
2. **If new errors appear** - Use `create_table_from_error.sh` to create missing tables
3. **Iterate** until server starts successfully

---

## 🔧 Quick Commands

### When you see a table error:
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/modernization/scripts
./create_table_from_error.sh "Table 'DARKEDEN.TableName' doesn't exist"
```

### To manually extract and create a table:
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/modernization/scripts
./extract_table_from_reference.sh TableName
mysql -u elcastle -pelca005 DARKEDEN < create_tablename_table.sql
```

---

## 📝 Tables That May Be Needed (From Code Analysis)

Based on loginserver code, these tables might be needed:

- ✅ ZoneGroupInfo (created)
- ✅ ZoneInfo (created)
- ✅ NonPKServerList (created)
- ✅ GameServerGroupInfo (already exists)
- ✅ GameServerInfo (already exists)
- ✅ WorldDBInfo (already exists)
- ⏳ LoginPayType (not in reference SQL - may not be needed)

---

## 🎯 Strategy

**Iterative approach is best:**
1. Start server → See error
2. Create missing table → Restart server
3. Repeat until server starts

This ensures we only create what's actually needed!

