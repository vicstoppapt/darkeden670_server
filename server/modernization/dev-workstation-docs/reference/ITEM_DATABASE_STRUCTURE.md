# Item Database Structure - Complete Reference

## Overview

**Items are stored in TWO types of tables:**

1. **`*Info` Tables** - Item templates/definitions
   - These define what items exist in the game (e.g., "Iron Sword", "Leather Boots")
   - Loaded by `*InfoManager::load()` during server initialization
   - Example: `SwordInfo`, `TrouserInfo`, `ARInfo`

2. **`*Object` Tables** - Actual item instances
   - These store items that exist in the game world (in inventories, on ground, equipped)
   - Each row is a unique item instance with an `ItemID`
   - Example: `SwordObject`, `TrouserObject`, `ARObject`

## Complete List of All InfoManagers and Their Tables

Based on `ItemInfoManager.cpp`, here are ALL item types that must be loaded:

### Standard Items (Slayer/Vampire)
| InfoManager | Database Table | Table Type | Status |
|-------------|---------------|------------|--------|
| ARInfoManager | `ARInfo` | Info | ✓ |
| BeltInfoManager | `BeltInfo` | Info | ✓ |
| CrossInfoManager | `CrossInfo` | Info | ✓ |
| BladeInfoManager | `BladeInfo` | Info | ✓ |
| BombInfoManager | `BombInfo` | Info | ✓ |
| BombMaterialInfoManager | `BombMaterialInfo` | Info | ✓ |
| BraceletInfoManager | `BraceletInfo` | Info | ✓ |
| CoatInfoManager | `CoatInfo` | Info | ✓ |
| ETCInfoManager | `ETCInfo` | Info | ✓ |
| GloveInfoManager | `GloveInfo` | Info | ✓ |
| HelmInfoManager | `HelmInfo` | Info | ✓ |
| HolyWaterInfoManager | `HolyWaterInfo` | Info | ✓ |
| KeyInfoManager | `KeyInfo` | Info | ✓ |
| LearningItemInfoManager | `LearningItemInfo` | Info | ⚠️ Needs fix |
| MagazineInfoManager | `MagazineInfo` | Info | ⚠️ Needs fix |
| MineInfoManager | `MineInfo` | Info | ⚠️ Needs fix |
| MoneyInfoManager | `MoneyInfo` | Info | ⚠️ Needs fix |
| MotorcycleInfoManager | `MotorcycleInfo` | Info | ⚠️ Needs fix |
| NecklaceInfoManager | `NecklaceInfo` | Info | ⚠️ Needs fix |
| PotionInfoManager | `PotionInfo` | Info | ⚠️ Needs fix |
| RingInfoManager | `RingInfo` | Info | ⚠️ Needs fix |
| SGInfoManager | `SGInfo` | Info | ⚠️ Needs fix |
| SMGInfoManager | `SMGInfo` | Info | ⚠️ Needs fix |
| ShieldInfoManager | `ShieldInfo` | Info | ⚠️ Needs fix |
| ShoesInfoManager | `ShoesInfo` | Info | ✓ |
| SwordInfoManager | `SwordInfo` | Info | ✓ Fixed |
| SRInfoManager | `SRInfo` | Info | ⚠️ Needs fix |
| TrouserInfoManager | `TrouserInfo` | Info | ✓ Fixed |
| WaterInfoManager | `WaterInfo` | Info | ✓ |

### Vampire Items
| InfoManager | Database Table | Table Type | Status |
|-------------|---------------|------------|--------|
| VampireBraceletInfoManager | `VampireBraceletInfo` | Info | ⚠️ Needs fix |
| VampireNecklaceInfoManager | `VampireNecklaceInfo` | Info | ⚠️ Needs fix |
| VampireRingInfoManager | `VampireRingInfo` | Info | ⚠️ Needs fix |
| VampireCoatInfoManager | `VampireCoatInfo` | Info | ✓ |
| VampireETCInfoManager | `VampireETCInfo` | Info | ✓ Fixed |
| VampireEarringInfoManager | `VampireEarringInfo` | Info | ⚠️ Needs fix |
| VampireWeaponInfoManager | `VampireWeaponInfo` | Info | ⚠️ Needs fix |
| VampireAmuletInfoManager | `VampireAmuletInfo` | Info | ⚠️ Needs fix |
| VampireCoupleRingInfoManager | `VampireCoupleRingInfo` | Info | ⚠️ Needs fix |
| VampirePortalItemInfoManager | `VampirePortalItemInfo` | Info | ⚠️ Needs fix |
| VampireTunningItemInfoManager | `VampireTunningItemInfo` | Info | ⚠️ Needs fix |
| VampireWingItemInfoManager | `VampireWingItemInfo` | Info | ⚠️ Needs fix |

### Ousters Items
| InfoManager | Database Table | Table Type | Status |
|-------------|---------------|------------|--------|
| OustersArmsbandInfoManager | `OustersArmsbandInfo` | Info | ⚠️ Needs fix |
| OustersBootsInfoManager | `OustersBootsInfo` | Info | ⚠️ Needs fix |
| OustersChakramInfoManager | `OustersChakramInfo` | Info | ⚠️ Needs fix |
| OustersCircletInfoManager | `OustersCircletInfo` | Info | ⚠️ Needs fix |
| OustersCoatInfoManager | `OustersCoatInfo` | Info | ⚠️ Needs fix |
| OustersPendentInfoManager | `OustersPendentInfo` | Info | ⚠️ Needs fix |
| OustersRingInfoManager | `OustersRingInfo` | Info | ⚠️ Needs fix |
| OustersStoneInfoManager | `OustersStoneInfo` | Info | ⚠️ Needs fix |
| OustersWristletInfoManager | `OustersWristletInfo` | Info | ⚠️ Needs fix |
| OustersHarmonicPendentInfoManager | `OustersHarmonicPendentInfo` | Info | ⚠️ Needs fix |
| OustersSummonItemInfoManager | `OustersSummonItemInfo` | Info | ⚠️ Needs fix |
| OustersTunningItemInfoManager | `OustersTunningItemInfo` | Info | ⚠️ Needs fix |
| OustersWingItemInfoManager | `OustersWingItemInfo` | Info | ⚠️ Needs fix |

### Special Items
| InfoManager | Database Table | Table Type | Status |
|-------------|---------------|------------|--------|
| SkullInfoManager | `SkullInfo` | Info | ✓ |
| MaceInfoManager | `MaceInfo` | Info | ✓ |
| SerumInfoManager | `SerumInfo` | Info | ✓ Fixed |
| SlayerPortalItemInfoManager | `SlayerPortalItemInfo` | Info | ⚠️ Needs fix |
| EventGiftBoxInfoManager | `EventGiftBoxInfo` | Info | ⚠️ Needs fix |
| EventStarInfoManager | `EventStarInfo` | Info | ⚠️ Needs fix |
| EventTreeInfoManager | `EventTreeInfo` | Info | ⚠️ Needs fix |
| EventETCInfoManager | `EventETCInfo` | Info | ⚠️ Needs fix |
| EventItemInfoManager | `EventItemInfo` | Info | ⚠️ Needs fix |
| RelicInfoManager | `RelicInfo` | Info | ⚠️ Needs fix |
| QuestItemInfoManager | `QuestItemInfo` | Info | ⚠️ Needs fix |
| BloodBibleInfoManager | `BloodBibleInfo` | Info | ⚠️ Needs fix |
| CastleSymbolInfoManager | `CastleSymbolInfo` | Info | ⚠️ Needs fix |
| CoupleRingInfoManager | `CoupleRingInfo` | Info | ⚠️ Needs fix |
| DyePotionInfoManager | `DyePotionInfo` | Info | ⚠️ Needs fix |
| ResurrectItemInfoManager | `ResurrectItemInfo` | Info | ⚠️ Needs fix |
| MixingItemInfoManager | `MixingItemInfo` | Info | ⚠️ Needs fix |
| LarvaInfoManager | `LarvaInfo` | Info | ⚠️ Needs fix |
| PupaInfoManager | `PupaInfo` | Info | ⚠️ Needs fix |
| ComposMeiInfoManager | `ComposMeiInfo` | Info | ⚠️ Needs fix |
| EffectItemInfoManager | `EffectItemInfo` | Info | ⚠️ Needs fix |
| CodeSheetInfoManager | `CodeSheetInfo` | Info | ⚠️ Needs fix |
| MoonCardInfoManager | `MoonCardInfo` | Info | ⚠️ Needs fix |
| SweeperInfoManager | `SweeperInfo` | Info | ⚠️ Needs fix |
| PetItemInfoManager | `PetItemInfo` | Info | ⚠️ Needs fix |
| PetFoodInfoManager | `PetFoodInfo` | Info | ⚠️ Needs fix |
| PetEnchantItemInfoManager | `PetEnchantItemInfo` | Info | ⚠️ Needs fix |
| LuckyBagInfoManager | `LuckyBagInfo` | Info | ⚠️ Needs fix |
| SMSItemInfoManager | `SMSItemInfo` | Info | ⚠️ Needs fix |
| CoreZapInfoManager | `CoreZapInfo` | Info | ⚠️ Needs fix |
| TrapItemInfoManager | `TrapItemInfo` | Info | ⚠️ Needs fix |
| WarItemInfoManager | `WarItemInfo` | Info | ⚠️ Needs fix |
| CarryingReceiverInfoManager | `CarryingReceiverInfo` | Info | ⚠️ Needs fix |
| ShoulderArmorInfoManager | `ShoulderArmorInfo` | Info | ⚠️ Needs fix |
| DermisInfoManager | `DermisInfo` | Info | ⚠️ Needs fix |
| PersonaInfoManager | `PersonaInfo` | Info | ⚠️ Needs fix |
| FasciaInfoManager | `FasciaInfo` | Info | ⚠️ Needs fix |
| MittenInfoManager | `MittenInfo` | Info | ⚠️ Needs fix |
| SubInventoryInfoManager | `SubInventoryInfo` | Info | ⚠️ Needs fix |

### Additional Items (from ItemInfoManager.cpp)
| InfoManager | Database Table | Table Type | Status |
|-------------|---------------|------------|--------|
| CommonQuestItemInfoManager | `CommonQuestItemInfo` | Info | ⚠️ Needs fix |
| EtherealChainInfoManager | `EtherealChainInfo` | Info | ⚠️ Needs fix |
| CheckMoneyInfoManager | `CheckMoneyInfo` | Info | ⚠️ Needs fix |
| CueOfAdamInfoManager | `CueOfAdamInfo` | Info | ⚠️ Needs fix |
| ContractOfBloodInfoManager | `ContractOfBloodInfo` | Info | ⚠️ Needs fix |
| RankGemInfoManager | `RankGemInfo` | Info | ⚠️ Needs fix |
| SkillBookInfoManager | `SkillBookInfo` | Info | ⚠️ Needs fix |
| SlayerTunningItemInfoManager | `SlayerTunningItemInfo` | Info | ⚠️ Needs fix |
| EventBallInfoManager | `EventBallInfo` | Info | ⚠️ Needs fix |
| CallNPCCardInfoManager | `CallNPCCardInfo` | Info | ⚠️ Needs fix |

## Object Tables (Item Instances)

Each `*Info` table has a corresponding `*Object` table:
- `ARObject` - stores AR item instances
- `SwordObject` - stores Sword item instances
- `TrouserObject` - stores Trouser item instances
- etc.

**Note:** Object tables are used by `initItemIDRegistry()` to determine the next available ItemID.

## Current Fix Status

✓ = Already fixed with COALESCE and error handling
⚠️ = Still uses `SELECT MAX(ItemType)` without COALESCE (needs fix)

## IMPORTANT: Nothing is Skipped!

- **ALL InfoManagers MUST load successfully** - if a table is missing, we handle it gracefully (empty manager)
- **ALL items from database are loaded** - no data is skipped, all rows are processed
- **The fix ensures:** Empty/missing tables don't crash the server, they just create empty managers

