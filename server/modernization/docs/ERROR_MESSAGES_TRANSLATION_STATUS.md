# Error Messages Translation Status

## Overview
Implemented bilingual (Korean + English) error messages throughout the codebase. Korean text is preserved for Korean players, English text is added for international developers.

## Implementation

### Infrastructure Created
- **`BilingualError.h`** - Core class for bilingual error messages
  - Stores both Korean and English text
  - Provides methods to retrieve messages in either language
  - Format: `[EN] English message [KR] 한국어 메시지`

### Format Standard
All error messages follow this format:
```
[EN] English error message [KR] 한국어 오류 메시지
```

This ensures:
- **Korean players** can read errors in their language
- **International developers** can understand errors in English
- **Server logs** contain both languages for debugging

## Completed Translations

### Critical Errors (Fixed)

#### 1. Directive Parsing Errors (`Directive.cpp`)
✅ **Fixed**: All parsing error messages now bilingual:
- `There's two or more parameters in condition`
  - EN: "There's two or more parameters in condition"
  - KR: "조건에 두 개 이상의 매개변수가 있습니다"
- `Invalid condition string`
  - EN: "Invalid condition string"
  - KR: "잘못된 조건 문자열"
- `Invalid action`
  - EN: "Invalid action"
  - KR: "잘못된 액션"
- `Invalid parameter`
  - EN: "Invalid parameter"
  - KR: "잘못된 매개변수"
- `No need for parameter in action`
  - EN: "No need for parameter in action"
  - KR: "액션에 매개변수가 필요하지 않습니다"

#### 2. Script Errors (`Script.cpp`)
✅ **Fixed**: All script error messages now bilingual:
- `Script::addSubject() : Out of bounds`
  - EN: "Out of bounds - Script has more than 15 subjects (current: X)"
  - KR: "범위를 벗어남 - 스크립트가 최대 15개 이상의 주제를 가지고 있습니다 (현재: X)"
  - **Includes ScriptID** for debugging
- `Script::getSubject() : Out of bounds`
  - EN: "Out of bounds - index X exceeds maximum 15 or current count Y"
  - KR: "범위를 벗어남 - 인덱스 X가 최대 15 또는 현재 개수 Y를 초과합니다"
- `Script::addContent() : Out of bounds`
  - EN: "Out of bounds - Script has more than 15 contents (current: X)"
  - KR: "범위를 벗어남 - 스크립트가 최대 15개 이상의 내용을 가지고 있습니다 (현재: X)"
- `Script::getContent() : Out of bounds`
  - EN: "Out of bounds - index X exceeds maximum 15 or current count Y"
  - KR: "범위를 벗어남 - 인덱스 X가 최대 15 또는 현재 개수 Y를 초과합니다"

#### 3. ScriptManager Debug Output (`ScriptManager.cpp`)
✅ **Added**: Bilingual warning before crash:
- Warns when ScriptID has more than 15 subjects
- Shows ScriptID and partial subject data for debugging

## Pending Translations

### High Priority (Server Startup/Critical)

1. **Database Errors** (`database/Connection.cpp`, `Statement.cpp`)
   - Connection failures
   - SQL query errors
   - Authentication errors

2. **Missing Table Errors** (`ResurrectLocationManager.cpp`)
   - "Table does not exist" errors

3. **Authentication Errors** (`loginserver/UserInfoManager.cpp`)
   - Login failures
   - Invalid credentials

4. **SQL Syntax Errors** (`GuildManager.cpp`, `Guild.cpp`)
   - Reserved word errors (already fixed SQL, but error messages could be bilingual)

5. **DirectiveSetManager Errors** (`Directive.cpp`)
   - "Out of bounds" errors (lines 314, 476)
   - "Table does not exist" error (line 258)

### Medium Priority (Runtime)

6. **Exception Classes** (`Core/Exception.h`)
   - Base exception messages
   - Error, SQLQueryException, etc.

7. **StringPool Errors** (`StringPool.cpp`)
   - Missing string errors

8. **Other "Out of bounds" Errors**
   - `SkillInfo.cpp` - SkillInfoManager errors
   - `MonsterInfo.cpp` - MonsterInfoManager errors
   - `SkillParentInfo.cpp` - SkillParentInfoManager errors
   - `SkillPropertyManager.cpp` - SkillPropertyManager errors

## Example Usage

### Before:
```cpp
throw("Script::addSubject() : Out of bounds");
```

### After:
```cpp
StringStream msg;
msg << "Script::addSubject() : [EN] Out of bounds - Script has more than " << SCRIPT_MAX_SUBJECTS 
    << " subjects (current: " << m_SubjectCount << ") [KR] 범위를 벗어남 - 스크립트가 최대 " 
    << SCRIPT_MAX_SUBJECTS << "개 이상의 주제를 가지고 있습니다 (현재: " << m_SubjectCount << ")";
msg << "\nScriptID: " << m_ScriptID;
cerr << msg.toString() << endl;
throw(msg.toString().c_str());
```

## Files Modified

1. `DK670_Source/server/dev-workstation/src/Core/BilingualError.h` - NEW
2. `DK670_Source/server/dev-workstation/src/server/gameserver/Directive.cpp` - UPDATED
3. `DK670_Source/server/dev-workstation/src/server/gameserver/Script.cpp` - UPDATED
4. `DK670_Source/server/dev-workstation/src/server/gameserver/ScriptManager.cpp` - UPDATED (debug output)

## Current Issue

**Script Out of Bounds Error**: A script in the database has more than 15 subjects (separated by "**"). The error message now shows:
- ScriptID causing the problem
- Current subject count
- Partial subject data

**Next Step**: Identify and fix the problematic script in the database, or increase `SCRIPT_MAX_SUBJECTS` if needed.

## Status

**IN PROGRESS** - Critical Directive and Script errors completed. Database and authentication errors pending.

---

**Priority**: HIGH - Error messages needed for debugging and user experience  
**Progress**: ~10% (10 error messages translated, ~100+ remaining)
