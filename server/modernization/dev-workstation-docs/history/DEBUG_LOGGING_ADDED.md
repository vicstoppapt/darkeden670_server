# Comprehensive Debug Logging Added

## Date: December 27, 2025

## Overview
Added extensive debug logging throughout `OptionInfoManager::load()` to identify exactly where the server hangs or breaks.

## Debug Points Added

### 1. Function Entry/Exit
- `[DEBUG] OptionInfoManager::load() - START`
- `[DEBUG] OptionInfoManager::load() - After release()`
- `[DEBUG] OptionInfoManager::load() - END (success)`

### 2. Database Operations
- `[DEBUG] OptionInfoManager::load() - Entered BEGIN_DB block`
- `[DEBUG] OptionInfoManager::load() - Creating statement...`
- `[DEBUG] OptionInfoManager::load() - Executing query...`
- `[DEBUG] OptionInfoManager::load() - Query executed, checking results...`
- `[DEBUG] OptionInfoManager::load() - Total options in result: <count>`
- `[DEBUG] OptionInfoManager::load() - OptionClassInfo query executed, rows: <count>`
- `[DEBUG] OptionInfoManager::load() - RareEnchantInfo query executed, rows: <count>`

### 3. Main Options Loop
- `[DEBUG] OptionInfoManager::load() - Starting while loop...`
- `[DEBUG] OptionInfoManager::load() - Loop iteration <count>, calling pResult->next()...`
- `[DEBUG] OptionInfoManager::load() - Creating new OptionInfo object...`
- `[DEBUG] OptionInfoManager::load() - Parsing option data (option <count>)...`
- `[DEBUG] OptionInfoManager::load() - Finished parsing, calling addOptionInfo()...`
- `[DEBUG] OptionInfoManager::load() - addOptionInfo() completed`
- `[DEBUG] OptionInfoManager::load() - About to add to OptionInfoSet...`
- `[DEBUG] OptionInfoManager::load() - Added to OptionInfoSet, starting gamble processing...`
- `[DEBUG] OptionInfoManager::load() - Option <count> fully completed, moving to next...`
- `[DEBUG] Finished all options loop!`

### 4. Gamble Processing Loop
- `[DEBUG] Starting gamble loop for option <count>, gambleRatio=<ratio>, will check <max> classes...`
- `[DEBUG] Gamble loop: checking class <ic>/<max> (ops done: <count>)...` (every 25th class)
- `[DEBUG] Completed gamble loop, total operations: <count>`

### 5. Gamble Ratio Calculation
- `[DEBUG] OptionInfoManager::load() - Starting gamble ratio calculation loop...`
- `[DEBUG] OptionInfoManager::load() - Max iterations: <count> (classes: <count> × levels: <count>)`
- `[DEBUG] OptionInfoManager::load() - Gamble ratio calculation completed!`

### 6. Exception Handling
- `[DEBUG] OptionInfoManager::load() - EXCEPTION CAUGHT: <error message>`

## What This Tells Us

When the server runs, we will now see:
1. **Exactly which option** it's processing when it hangs
2. **Which step** within that option's processing it's stuck on
3. **How many operations** have been completed in gamble loops
4. **Database query status** at each step
5. **Any exceptions** that occur with full context

## Example Output Sequence

```
[DEBUG] OptionInfoManager::load() - START
[DEBUG] OptionInfoManager::load() - After release()
[DEBUG] OptionInfoManager::load() - Entered BEGIN_DB block
[DEBUG] OptionInfoManager::load() - Creating statement...
[DEBUG] OptionInfoManager::load() - Executing query...
[DEBUG] OptionInfoManager::load() - Query executed, checking results...
[DEBUG] OptionInfoManager::load() - Total options in result: 271
[DEBUG] OptionInfoManager::load() - Starting while loop...
[DEBUG] OptionInfoManager::load() - Loop iteration 57, calling pResult->next()...
  [Opt 57] Type=57, Ratio=3, GambleLevel=91
 [DEBUG] About to add to OptionInfoSet...
 [DEBUG] Added to OptionInfoSet, starting gamble processing...
 [DEBUG] Starting gamble loop for option 57, gambleRatio=3, will check 105 classes...
 [DEBUG] Gamble loop: checking class 0/105 (ops done: 0)...
 [DEBUG] Gamble loop: checking class 25/105 (ops done: 220)...
 [DEBUG] Completed gamble loop, total operations: 220
 -> Gamble: 22 classes × 10 levels = 220 operations
 [DEBUG] Option 57 fully completed, moving to next...
```

## Next Steps

When you run the server and it hangs, the last debug message will tell us exactly where it stopped:
- If it stops after "Loop iteration X", it's stuck in `pResult->next()`
- If it stops after "Starting gamble loop", it's stuck in the gamble processing
- If it stops after "Starting gamble ratio calculation", it's stuck in that loop
- If it stops after a specific class number, we know which class is causing issues

All debug messages use `cerr` (stderr) so they won't be suppressed by stdout redirection.

