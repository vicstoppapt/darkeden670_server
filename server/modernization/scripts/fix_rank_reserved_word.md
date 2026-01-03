# Fix Rank Reserved Word Issue

**Problem:** `Rank` is a reserved word in MySQL 8, so all SQL queries using it must escape it with backticks.

**Files to Fix:**
1. `GuildManager.cpp` - Line 263
2. `Guild.cpp` - Multiple lines (54, 59, 67, 72, 97, 135, 184, 211, 847, 880, 884, 888)

**Fix Pattern:**
- `Rank` → `` `Rank` ``
- `GM.Rank` → `` GM.`Rank` ``

**Example Fix:**
```cpp
// Before:
pResult = pStmt->executeQuery( "SELECT GuildID, Name, Rank, RequestDateTime, LogOn FROM GuildMember WHERE Rank IN ( 0, 1, 2, 3 )" );

// After:
pResult = pStmt->executeQuery( "SELECT GuildID, Name, `Rank`, RequestDateTime, LogOn FROM GuildMember WHERE `Rank` IN ( 0, 1, 2, 3 )" );
```

