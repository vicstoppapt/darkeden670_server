# Table Creation Guide for Missing Tables

**Purpose:** Guide to create missing database tables as server errors appear

---

## Quick Method: Create Table from Error

When you see an error like:
```
Table 'DARKEDEN.ZoneGroupInfo' doesn't exist
```

Run:
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/modernization/scripts
./create_table_from_error.sh "Table 'DARKEDEN.ZoneGroupInfo' doesn't exist"
```

This will:
1. Extract the table definition from reference SQL
2. Create a SQL script
3. Execute it to create the table

---

## Manual Method

### Step 1: Extract Table Definition

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/modernization/scripts
./extract_table_from_reference.sh TableName
```

This creates `create_tablename_table.sql`

### Step 2: Create the Table

```bash
mysql -u elcastle -pelca005 DARKEDEN < create_tablename_table.sql
```

---

## Currently Created Tables

### For Loginserver

1. ✅ **WorldDBInfo** - Database connection info (already existed)
2. ✅ **ZoneGroupInfo** - Zone group mapping
3. ✅ **NonPKServerList** - Non-PK server list (optional)
4. ⏳ **ZoneInfo** - Zone information (script created, needs execution)

---

## Tables Needed by Loginserver (From Code Analysis)

Based on code inspection, these tables are queried at startup:

### Critical (Required)
- ✅ `WorldDBInfo` - Database connections
- ✅ `ZoneGroupInfo` - Zone group mapping  
- ⏳ `ZoneInfo` - Zone information
- ✅ `GameServerGroupInfo` - Game server groups (already exists)
- ✅ `GameServerInfo` - Game server information (already exists)

### Optional
- ✅ `NonPKServerList` - Non-PK server configuration (created, can be empty)
- ⏳ `LoginPayType` - Pay type configuration (not in reference SQL, may not be needed)

---

## Iterative Approach

The best approach is to:

1. **Start the server** and see what error appears
2. **Extract and create** the missing table
3. **Restart the server** and repeat

This ensures you only create tables that are actually needed!

---

## Scripts Available

- `create_table_from_error.sh` - Quick create from error message
- `extract_table_from_reference.sh` - Extract table definition
- `create_all_missing_tables.sh` - Batch create (may need customization)

---

## Notes

- Tables are created with `utf8mb4` charset (modern MySQL 8)
- Tables use `MyISAM` engine (for compatibility)
- Empty tables are OK - server can work with empty structures
- Data can be imported later if needed from reference SQL

