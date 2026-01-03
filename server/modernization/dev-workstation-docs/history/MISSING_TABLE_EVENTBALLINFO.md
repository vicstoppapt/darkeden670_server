# Missing Table: EventBallInfo

## Status

**Table Missing:** `EventBallInfo`

## Details

- **InfoManager:** `EventBallInfoManager` (in `EventBall.cpp`)
- **Status:** Code exists but table is missing from database
- **Initialization:** `EventBallInfoManager` is **NOT** initialized in `ItemInfoManager.cpp`
- **Impact:** EventBall items cannot be loaded, but server will continue (error handling prevents crash)

## Analysis

The `EventBall.cpp` file exists and has a complete InfoManager implementation, but:
1. `EventBallInfoManager` is not initialized in `ItemInfoManager.cpp`
2. `EventBallInfo` table does not exist in the database
3. This appears to be an optional/unused feature

## Options

### Option 1: Ignore (Recommended)
If EventBall items are not used in the game, the current error handling will gracefully skip loading them. The server will continue normally.

### Option 2: Create Table
If EventBall items should be available, create the table based on the query structure in `EventBall.cpp`:

```sql
CREATE TABLE IF NOT EXISTS `EventBallInfo` (
  `ItemType` INT NOT NULL,
  `Name` VARCHAR(255) DEFAULT NULL,
  `EName` VARCHAR(255) DEFAULT NULL,
  `Price` INT DEFAULT NULL,
  `Volume` INT DEFAULT NULL,
  `Weight` INT DEFAULT NULL,
  `Ratio` INT DEFAULT NULL,
  PRIMARY KEY (`ItemType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
```

### Option 3: Initialize InfoManager
If you want EventBall items, also add initialization to `ItemInfoManager.cpp`:

```cpp
#include "EventBall.h"
// ... in ItemInfoManager::init()
g_pEventBallInfoManager = new EventBallInfoManager();
g_pEventBallInfoManager->init();
m_InfoClassManagers[Item::ITEM_CLASS_EVENT_BALL] = g_pEventBallInfoManager;
EventBall::initItemIDRegistry();
```

## Current Status

✅ **Fixed:** Query bug in `EventBall.cpp` line 215 (was using wrong query)
⚠️ **Missing:** `EventBallInfo` table in database
⚠️ **Not Initialized:** `EventBallInfoManager` in `ItemInfoManager.cpp`

## Recommendation

Since EventBall is not initialized in ItemInfoManager, it's likely an unused/optional feature. The current error handling will prevent crashes, so you can safely ignore this missing table unless you specifically need EventBall items.

