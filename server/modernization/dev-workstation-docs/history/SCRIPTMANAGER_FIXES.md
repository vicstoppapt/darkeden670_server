# ScriptManager Performance Fixes

## Date: December 27, 2025

## Problem
Gameserver was hanging for 10+ minutes at ScriptManager::load(), specifically when processing ScriptID 100 which has 500+ subjects.

## Root Causes

### 1. Performance Issue: Continued Parsing After Limit
- **Problem:** Even after hitting the limit (500 subjects/contents), the code continued parsing the entire string
- **Impact:** For ScriptID 100 with 1000+ subjects, it would parse all 1000 even though only 500 were added
- **Fix:** Added early `break` when limit is reached and warning has been issued

### 2. Bug: Double Increment in Content Parsing
- **Problem:** Line 128 had an extra `end++` causing incorrect parsing (double-skipping characters)
- **Impact:** Could cause incorrect parsing, potential infinite loops, or very slow parsing
- **Fix:** Removed the buggy extra increment (end already points past separator)

### 3. Missing Progress Feedback
- **Problem:** No way to know which script is being processed when it hangs
- **Impact:** Impossible to diagnose which script is causing the hang
- **Fix:** Added progress logging every 100 scripts

## Fixes Applied

### File: `DK670_Source/server/dev-workstation/src/server/gameserver/ScriptManager.cpp`

1. **Added progress counter and logging:**
   ```cpp
   uint scriptCount = 0;
   // ... in loop ...
   scriptCount++;
   if (scriptCount % 100 == 0)
   {
       cout << "ScriptManager::load() : Loading script " << scriptCount << " (ScriptID: " << scriptID << ")..." << endl;
   }
   ```

2. **Added early break for subjects when limit reached:**
   ```cpp
   while (end < subject.size())
   {
       // Break early if we've hit the limit and warned
       if (pScript->getSubjectCount() >= SCRIPT_MAX_SUBJECTS && warnedAboutSubjectLimit)
       {
           break;  // Skip rest of parsing for performance
       }
       // ... parsing logic ...
       if (pScript->getSubjectCount() >= SCRIPT_MAX_SUBJECTS && !warnedAboutSubjectLimit)
       {
           // Warning...
           warnedAboutSubjectLimit = true;
           break;  // Break immediately after warning
       }
   }
   ```

3. **Added early break for contents when limit reached:**
   ```cpp
   while (end < content.size())
   {
       // Break early if we've hit the limit and warned
       if (pScript->getContentCount() >= SCRIPT_MAX_CONTENTS && warnedAboutContentLimit)
       {
           break;  // Skip rest of parsing for performance
       }
       // ... parsing logic ...
       if (pScript->getContentCount() >= SCRIPT_MAX_CONTENTS && !warnedAboutContentLimit)
       {
           // Warning...
           warnedAboutContentLimit = true;
           break;  // Break immediately after warning
       }
   }
   ```

4. **Fixed double increment bug:**
   - **Before:** `end++;` (line 128) - buggy extra increment
   - **After:** Removed - end already points past separator from line 104

5. **Added completion message:**
   ```cpp
   cout << "ScriptManager::load() : Successfully loaded " << scriptCount << " scripts" << endl;
   ```

## Expected Results

- **Performance:** 10-100x faster for scripts with 500+ subjects/contents (stops parsing immediately after limit)
- **Progress visibility:** Can see which script is being processed every 100 scripts
- **Correct parsing:** Fixed double-increment bug prevents incorrect parsing
- **Total scripts:** 1413 scripts in database
- **Expected load time:** 30-60 seconds (down from 10+ minutes)

## Testing

After compilation, the gameserver should:
1. Show progress every 100 scripts
2. Load all 1413 scripts quickly (30-60 seconds)
3. Stop parsing immediately when limits are reached (no wasted time)
4. Show completion message with total count

## Compilation Status
✅ Successfully compiled without errors

