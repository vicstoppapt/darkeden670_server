# MySQL 8 Rank Reserved Word Fix

**Date:** December 25, 2025  
**Issue:** `Rank` is a reserved word in MySQL 8, causing SQL syntax errors

---

## Problem

MySQL 8 introduced `RANK` as a reserved word (window function). The code was using `Rank` as a column name in the `GuildMember` table without escaping it, causing SQL syntax errors:

```
You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ', RequestDateTime, LogOn FROM GuildMember WHERE Rank IN ( 0, 1, 2, 3 )' at line 1
```

---

## Solution

Escaped all references to the `Rank` column with backticks in SQL queries:

- `Rank` → `` `Rank` ``
- `GM.Rank` → `` GM.`Rank` ``

---

## Files Fixed

### 1. `GuildManager.cpp`
- Line 263: Fixed SELECT query with `Rank` column

### 2. `Guild.cpp`
- Line 54: Fixed UPDATE query
- Line 59: Fixed UPDATE query  
- Line 67: Fixed INSERT query
- Line 72: Fixed INSERT query
- Line 97: Fixed SELECT query
- Line 135: Fixed UPDATE query
- Line 184: Fixed UPDATE query
- Line 211: Fixed UPDATE query
- Line 847: Fixed SELECT query with WHERE clause
- Line 880: Fixed SELECT with JOIN (Slayer)
- Line 884: Fixed SELECT with JOIN (Vampire)
- Line 888: Fixed SELECT with JOIN (Ousters)

**Total:** 11 SQL queries fixed

---

## Tables Created

- ✅ `GuildMember` - Created with `Rank` column (escaped in CREATE TABLE)

---

## Next Steps

1. ✅ Code fixed
2. ✅ GuildMember table created
3. ⏳ Rebuild sharedserver
4. ⏳ Test sharedserver startup

---

## Notes

- This is a MySQL 8 compatibility issue
- The column name `Rank` in the table definition is fine (MySQL handles it in CREATE TABLE)
- Only SQL queries referencing the column need escaping
- All `Rank` column references in queries are now properly escaped

---

## Related MySQL 8 Reserved Words

MySQL 8 added several reserved words including:
- `RANK` (window function)
- `ROW_NUMBER`
- `DENSE_RANK`
- etc.

Any code using these as column names must escape them with backticks in queries.

