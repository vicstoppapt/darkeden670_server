# DarkEden v670 Server Build - Scripts Reference

**Date:** December 17, 2025  
**Purpose:** Complete reference of all build and fix scripts created

---

## 📋 Scripts Overview

**Total Scripts:** 31  
**Purpose:** Automate build fixes for DarkEden v670 server on modern GCC 13.x

---

## 🔧 Script Categories

### 1. Build Infrastructure (3 scripts)

#### `build.sh`
- **Purpose:** Main automated build orchestrator
- **Usage:** `./build.sh allloginserver [parallel_jobs] [verbose]`
- **Function:** Orchestrates Makefile updates, dependency fixes, clean build, library management

#### `update_makefiles.sh`
- **Purpose:** Modernize Makefiles for Ubuntu 24/GCC 13
- **Changes:**
  - Removes STLPort references (`STLDIR`, `-lstlport`)
  - Adds `-std=c++98` flag
  - Fixes include paths

#### `fix_dependencies.sh`
- **Purpose:** Remove malformed dependency rules
- **Changes:**
  - Removes orphaned system header dependencies
  - Removes STL container type dependencies
  - Fixes continuation line issues

---

### 2. Source Compatibility Fixes (3 scripts)

#### `fix_source_compatibility.sh`
- **Purpose:** Fix common source code compatibility issues
- **Changes:**
  - `<slist>` → `<list>`
  - `<hash_map>` → `<ext/hash_map>` with `using __gnu_cxx::hash_map;`
  - `<hash_set>` → `<ext/hash_set>` with `using __gnu_cxx::hash_set;`
  - Fixes unqualified `find()` → `std::find()`
  - Adds missing `<algorithm>` includes

#### `fix_missing_implementations.sh`
- **Purpose:** Find and copy missing `.cpp` implementations for packet classes
- **Function:** Checks headers in `dev-workstation/src/Core/Gpackets/` and copies base implementations to `LS` directories

#### `copy_all_missing_implementations.sh`
- **Purpose:** Copy all missing `.cpp` implementations from base to LS directories
- **Function:** Bulk copy operation for all packet types

---

### 3. Constructor & Vtable Fixes (20 scripts)

#### `fix_all_missing_constructors.sh`
- **Purpose:** Add default constructors to packet implementation files
- **Function:** Identifies files with missing constructors and inserts basic implementations

#### `remove_duplicate_constructors.sh`
- **Purpose:** Remove duplicate constructor definitions
- **Function:** Identifies and removes redundant constructor definitions

#### `fix_all_duplicates.sh`
- **Purpose:** Fix all duplicate constructor definitions
- **Function:** Iterates through `Gpackets/LS` and `Cpackets/LS`, replaces content with base implementations

#### `fix_remaining_duplicates.sh`
- **Purpose:** Fix specific list of remaining duplicate constructor errors
- **Targets:** GCAttackArmsOK4, GCAttackArmsOK5, GCAttackMeleeOK1-3, GCAttack, GCBloodDrainOK1-3, GCCannotAdd

#### `fix_all_remaining.sh`
- **Purpose:** Fix duplicate and implicitly-declared constructor errors
- **Targets:** GCChangeShape, GCCrossCounterOK1-3, GCDeleteEffectFromTile, GCChangeInventoryItemNum, GCCastingSkill, GCCannotUse, GCChangeWeather, GCCreatureDied, GCDeleteandPickUpOK, GCChangeDarkLight

#### `fix_final_errors.sh`
- **Purpose:** Fix final duplicate and implicitly-declared constructor errors
- **Targets:** GCDeleteInventoryItem, GCDeleteObject, GCDisconnect, GCFakeMove, GCFastMove, GCGetDamage, GCGetOffMotorCycle, GCGetOffMotorCycleFailed, GCGetOffMotorCycleOK

#### `fix_all_remaining_errors.sh`
- **Purpose:** Fix remaining duplicate and implicitly-declared constructor errors
- **Targets:** GCLearnSkillReady, GCMakeItemOK, GCMakeItemFail, GCMineExplosionOK1-2, GCMorph1, GCMorphVampire2, GCMove, GCMorphSlayer2, GCMoveError, GCLightning, GCModifyInformation

#### `fix_last_duplicates.sh`
- **Purpose:** Fix last set of duplicate and implicitly-declared constructor errors
- **Targets:** GCHPRecoveryStartToSelf, GCHPRecoveryStartToOthers, GCKnockBack, GCKnocksTargetBackOK1-2, GCKnocksTargetBackOK4-5, GCLearnSkillOK, GCGlobalChat

#### `fix_final_12_errors.sh`
- **Purpose:** Fix final 12 errors identified as duplicate or implicitly-declared constructors
- **Targets:** GCLearnSkillReady, GCMakeItemOK, GCMakeItemFail, GCMineExplosionOK1-2, GCMorph1, GCMorphVampire2, GCMove, GCMorphSlayer2, GCMoveError, GCLightning, GCModifyInformation

#### `fix_final_4_errors.sh`
- **Purpose:** Fix last 4 redefinition errors
- **Targets:** GCKickMessage, GCMonsterKillQuestInfo, GCAddOustersCorpse, GCDownSkillOK
- **Function:** Removes constructor definitions from `.cpp` files (defined inline in headers)

#### `fix_remaining_constructors_2.sh` through `fix_remaining_constructors_19.sh` (18 scripts)
- **Purpose:** Batch fixes for remaining constructor errors
- **Function:** Each script fixes 12 duplicate/implicitly-declared constructor errors
- **Total Files Fixed:** ~216 files across all 18 scripts

#### `fix_vtable_errors.sh`
- **Purpose:** Fix vtable errors by copying full implementations
- **Function:** Targets specific files and copies implementations from base directories to LS subdirectories

#### `fix_all_remaining_vtables.sh`
- **Purpose:** Comprehensive fix for all remaining vtable errors
- **Function:** Extracts error list from build output and copies base implementations

#### `fix_remaining_gc_vtables.sh`
- **Purpose:** Fix remaining GC packet vtable errors
- **Targets:** GCAddEffect, GCAddEffectToTile, GCAddGearToInventory, GCAddGearToZone, GCAddMonster, GCAddMonsterFromBurrowing, GCAddMonsterFromTransformation, GCAddInstalledMineToZone, GCAddNewItemToZone, GCDownSkillOK

#### `fix_all_remaining_vtable_errors.sh`
- **Purpose:** Fix ALL remaining vtable errors by copying complete implementations
- **Function:** Copies ALL GC, CG, and SG packet implementations (931 files!)

---

### 4. Handler Fixes (3 scripts)

#### `fix_missing_handlers.sh`
- **Purpose:** Create stub implementations for missing handler `execute` methods
- **Function:** Creates basic stub `execute` methods in `Cpackets/LS` and `Spackets/LS` directories
- **Format:** Wrapped in `__BEGIN_TRY __END_DEBUG_EX ... __END_DEBUG_EX __END_CATCH`

#### `fix_handler_includes.sh`
- **Purpose:** Fix include paths in handler files
- **Changes:**
  - `#include "PacketName.h"` → `#include "../PacketName.h"`
  - Adds `#include "../../Player.h"`

#### `fix_all_player_includes.sh`
- **Purpose:** Fix all Player.h include paths in handlers
- **Function:** Removes wrong paths and adds correct `#include "../../Player.h"`

---

### 5. Packet Implementation Fixes (6 scripts)

#### `fix_gm_gl_lc_packets.sh`
- **Purpose:** Fix GM, GL, and LC packet implementations for login server
- **Function:** Copies base implementations to LS directories and fixes include paths
- **Targets:** GMServerInfo, GLIncomingConnection, GLIncomingConnectionError, GLIncomingConnectionOK, GLKickVerify, LCCreatePCError, LCCreatePCOK, LCDeletePCError, LCDeletePCOK, LCPCList, LCQueryResultPlayerID, LCQueryResultCharacterName, LCReconnect, LCRegisterPlayerError, LCRegisterPlayerOK, LCSelectPCError, LCVersionCheckOK, LGIncomingConnection, LGIncomingConnectionOK, LGIncomingConnectionError

#### `fix_remaining_cg_lc_packets.sh`
- **Purpose:** Fix remaining CG and LC packet implementations
- **Targets:** CGWhisper, CGSetSlayerHotKey, CGSetVampireHotKey, CGSelectPortal, CGMouseToStash, CGStashToMouse, CGStashList, CGStashDeposit, CGStashWithdraw, CGStashRequestBuy, CGTradePrepare, CGTradeAddItem, CGTradeRemoveItem, CGTradeMoney, CGTradeFinish, CGSkillToObject, CGSkillToSelf, LCVersionCheckError, LCServerList, LCWorldList

#### `copy_all_ls_implementations.sh`
- **Purpose:** Copy ALL missing implementations from base to LS directories
- **Function:** Comprehensive copy operation for Cpackets, Spackets, Gpackets, and Lpackets

#### `fix_all_remaining_linker_errors.sh`
- **Purpose:** Comprehensive fix for ALL remaining linker errors
- **Function:** Copies ALL missing implementations from base directories to LS directories
- **Scope:** CG, CL, SG, GM, GL, LC, LG packets

#### `fix_gg_gs_packets.sh`
- **Purpose:** Fix GG and GS packet implementations in LS directory
- **Function:** Copies base implementations and fixes include paths
- **Targets:** All GG* and GS* packets

---

### 6. Include Path Fixes (4 scripts)

#### `fix_all_ls_includes.sh`
- **Purpose:** Fix include paths in LS specific `.cpp` files
- **Changes:** `#include "Filename.h"` → `#include "../Filename.h"`

#### `fix_socket_encrypt_includes.sh`
- **Purpose:** Fix SocketEncrypt and Assert include paths in LS directories
- **Changes:**
  - `#include "../SocketEncryptInputStream.h"` → `#include "../../SocketEncryptInputStream.h"`
  - `#include "../SocketEncryptOutputStream.h"` → `#include "../../SocketEncryptOutputStream.h"`
  - `#include "Assert.h"` → `#include "../../Assert.h"`

#### `fix_all_socket_encrypt_paths.sh`
- **Purpose:** Fix ALL SocketEncrypt include paths in LS directories
- **Function:** Uses `find` to fix all files in Gpackets/LS, Cpackets/LS, Spackets/LS

#### `fix_all_socket_stream_paths.sh`
- **Purpose:** Fix ALL Socket stream include paths in LS directories
- **Changes:**
  - `#include "../SocketInputStream.h"` → `#include "../../SocketInputStream.h"`
  - `#include "../SocketOutputStream.h"` → `#include "../../SocketOutputStream.h"`

#### `fix_slist_in_ls_cpp.sh`
- **Purpose:** Fix slist references in LS .cpp files
- **Changes:** `slist<` → `list<`, `slist>` → `list>`

---

## 📊 Script Statistics

| Category | Count | Purpose |
|----------|-------|---------|
| Build Infrastructure | 3 | Makefile and build orchestration |
| Source Compatibility | 3 | STLPort migrations, includes |
| Constructor/Vtable | 20 | Missing constructors, duplicates, vtables |
| Handler Fixes | 3 | Handler stubs and includes |
| Packet Implementations | 6 | Copying implementations to LS |
| Include Paths | 4 | Fixing include paths |
| **TOTAL** | **31** | **All build fixes** |

---

## 🎯 Usage Examples

### Run a specific fix script:
```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server
chmod +x fix_script_name.sh
./fix_script_name.sh
```

### Run build:
```bash
./build.sh allloginserver
```

### Run build with verbose output:
```bash
./build.sh allloginserver 24 verbose
```

---

## 📝 Notes

- All scripts are designed to be idempotent (safe to run multiple times)
- Scripts use relative paths and should be run from the server directory
- Most scripts include progress output
- Scripts are designed for WSL Ubuntu 24.04 with GCC 13.x

---

**Last Updated:** December 17, 2025 - All scripts documented

