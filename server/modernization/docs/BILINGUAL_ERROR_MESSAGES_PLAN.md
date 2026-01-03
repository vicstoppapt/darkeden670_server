# Bilingual Error Messages Plan (Korean + English)

## Overview
Implement bilingual error messages (Korean + English) throughout the server codebase, starting with error messages first (as requested).

## Current State

### Error Message Sources Found:
1. **StringPool System** (`StringPool.h/cpp`)
   - Loads game strings from `GSStringPool` database table
   - Used for in-game messages (already supports Korean)
   - String IDs defined in `StringPool.h` (STRID_*)

2. **Exception Classes** (`Exception.h`)
   - `Error`, `NoSuchElementException`, `SQLQueryException`, etc.
   - Currently use `const char*` or `string` messages
   - Hardcoded in throw statements

3. **Direct Error Messages**
   - `cerr` statements with hardcoded English messages
   - `throw()` statements with string literals
   - Korean comments in error descriptions

## Implementation Strategy

### Phase 1: Create Bilingual Error Message Infrastructure

#### 1.1 Create `BilingualError` Class
```cpp
class BilingualError {
    string m_Korean;
    string m_English;
public:
    BilingualError(const string& korean, const string& english);
    const char* getKorean() const;
    const char* getEnglish() const;
    // Get message based on server language setting
    const char* getMessage() const;
};
```

#### 1.2 Extend Exception Classes
- Add `BilingualError` support to existing Exception classes
- Create new `BilingualException` base class
- Support both old-style (string) and new-style (bilingual) errors

#### 1.3 Language Detection
- Use existing language detection from client code
- Add server-side language configuration
- Default to English for logs, Korean for player messages

### Phase 2: Error Message Translation (Priority Order)

#### 2.1 Critical Server Errors (Start Here)
- Database connection errors
- Authentication failures  
- Initialization failures
- Missing table/data errors

#### 2.2 Runtime Errors
- SQL query errors
- Invalid protocol exceptions
- Resource not found errors
- Permission denied errors

#### 2.3 Game Logic Errors
- Invalid player actions
- Item/character errors
- Guild/party errors
- Zone/warp errors

### Phase 3: Translation Format

For each error message, provide both Korean and English:

**Example:**
```cpp
// Before:
throw Error("Table 'DARKEDEN.WorldDBInfo' doesn't exist");

// After:
throw BilingualError(
    "테이블 'DARKEDEN.WorldDBInfo'이(가) 존재하지 않습니다.",
    "Table 'DARKEDEN.WorldDBInfo' doesn't exist"
);
```

**Or use macros for convenience:**
```cpp
#define THROW_BILINGUAL_ERROR(kr, en) throw BilingualError(kr, en)

THROW_BILINGUAL_ERROR(
    "테이블이 존재하지 않습니다.",
    "Table does not exist"
);
```

## Files to Modify (Priority Order)

### High Priority (Server Startup/Initialization):
1. `database/Connection.cpp` - Database connection errors
2. `database/Statement.cpp` - SQL query errors  
3. `database/DatabaseManager.cpp` - Database manager errors
4. `sharedserver/ResurrectLocationManager.cpp` - Table not found errors
5. `loginserver/*.cpp` - Login/authentication errors
6. `gameserver/Directive.cpp` - Parsing errors (currently crashing)

### Medium Priority (Runtime):
7. `sharedserver/GuildManager.cpp` - Guild errors
8. `sharedserver/Guild.cpp` - Guild operation errors
9. `gameserver/StringPool.cpp` - String loading errors
10. Exception classes - Core error infrastructure

### Low Priority (Game Logic):
11. Game action errors
12. Item/equipment errors
13. Zone/teleport errors

## Implementation Steps

### Step 1: Create Infrastructure
- [ ] Create `BilingualError.h` and `BilingualError.cpp`
- [ ] Create `BilingualException.h` (extends Exception)
- [ ] Add language configuration support
- [ ] Test with one error message

### Step 2: Translate Critical Errors
- [ ] Database errors (Connection.cpp, Statement.cpp)
- [ ] Missing table errors (ResurrectLocationManager.cpp)
- [ ] Authentication errors (UserInfoManager.cpp)
- [ ] Parsing errors (Directive.cpp) - **CURRENT CRASH FIX**

### Step 3: Create Error Message Database
- [ ] Create `ErrorMessages` table in DARKEDEN database
- [ ] Store Korean and English for each error
- [ ] Load at server startup
- [ ] Cache for performance

### Step 4: Update Existing Code
- [ ] Replace hardcoded `throw Error(...)` with bilingual versions
- [ ] Replace `cerr` error messages with bilingual versions
- [ ] Update exception handling to display both languages

### Step 5: Testing
- [ ] Test error messages in Korean mode
- [ ] Test error messages in English mode
- [ ] Verify server logs show appropriate language
- [ ] Verify player messages show appropriate language

## StringPool Integration

**Current:** `GSStringPool` table stores game strings in Korean
**Enhancement:** Add English column to `GSStringPool` table

```sql
ALTER TABLE GSStringPool ADD COLUMN String_EN TEXT;
```

Then modify `StringPool::load()` to load both languages based on server config.

## Error Message Format Standards

### Korean Format:
- Use formal/polite language (존댓말)
- Clear, descriptive error messages
- Include context (table name, operation, etc.)

### English Format:
- Clear, technical error messages
- Follow standard error message conventions
- Include context (table name, operation, etc.)

## Example Implementation

### Error Message Definition File:
```cpp
// ErrorMessages.h
namespace ErrorMessages {
    // Database Errors
    extern const BilingualError TABLE_NOT_FOUND;
    extern const BilingualError CONNECTION_FAILED;
    extern const BilingualError SQL_QUERY_FAILED;
    
    // Parsing Errors
    extern const BilingualError DIRECTIVE_PARSE_ERROR;
    extern const BilingualError INVALID_PARAMETER_COUNT;
}
```

### Usage:
```cpp
// In Directive.cpp
if (paramCount != 0) {
    throw ErrorMessages::INVALID_PARAMETER_COUNT;
}
```

## Benefits

1. **Korean Players**: See errors in their native language
2. **International Developers**: Understand errors in English
3. **Debugging**: Server logs can show both languages
4. **Maintainability**: Centralized error message management
5. **Consistency**: Standardized error message format

## Status

**NOT STARTED** - Awaiting approval to begin implementation

## Next Steps

1. Fix Directive.cpp parsing bug (IN PROGRESS)
2. Create BilingualError infrastructure
3. Start translating critical error messages
4. Test with gameserver startup

---

**Priority**: HIGH - Error messages needed for debugging and user experience  
**Estimated Time**: 2-3 days for critical errors, 1-2 weeks for full implementation

