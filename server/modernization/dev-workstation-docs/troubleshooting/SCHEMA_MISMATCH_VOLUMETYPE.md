# Troubleshooting: VolumeType Column Missing

## Problem

When starting the `gameserver`, you may see numerous errors like:
```
Stmt::EQ real Query Error : Unknown column 'VolumeType' in 'field list'
virtual void OustersArmsbandInfoManager::load() : SQLQueryException : Unknown column 'VolumeType' in 'field list'
```

This affects approximately **80+ item-related tables**, preventing them from loading item definitions from the database.

## Root Cause

The server code expects a `VolumeType` column in various `*Info` tables, but the database schema from your migration doesn't include this column. The `VolumeType` column specifies the inventory volume/size type for each item.

From the source code analysis:
- `VolumeType` is read as an integer (`pResult->getInt()`)
- It appears in SQL queries like: `SELECT ItemType, Name, EName, Price, VolumeType, Volume, Weight, Ratio FROM WaterInfo`
- It's used to determine inventory space requirements for items

## Affected Tables

The following tables are known to require the `VolumeType` column:

### Armor/Equipment Tables:
- `OustersArmsbandInfo`, `OustersBootsInfo`, `OustersCapInfo`, `OustersChakramInfo`, `OustersCircletInfo`, `OustersCoatInfo`, `OustersGloveInfo`, `OustersPendentInfo`, `OustersRingInfo`, `OustersShieldInfo`, `OustersStoneInfo`, `OustersVestInfo`, `OustersWristletInfo`
- `SlayerArmsbandInfo`, `SlayerBootsInfo`, `SlayerCapInfo`, `SlayerGloveInfo`, `SlayerShieldInfo`, `SlayerVestInfo`
- `VampireArmsbandInfo`, `VampireBootsInfo`, `VampireCapInfo`, `VampireGloveInfo`, `VampireShieldInfo`, `VampireVestInfo`
- `VampireBraceletInfo`, `VampireCoatInfo`, `VampireNecklaceInfo`, `VampireRingInfo`, `VampireCoupleRingInfo`

### Weapon Tables:
- `SGInfo`, `SMGInfo`, `SRInfo`, `MaceInfo`, `ShieldInfo`, `ShoesInfo`, `SweeperInfo`

### Item Tables:
- `WaterInfo`, `WarItemInfo`, `TrapItemInfo`, `SMSItemInfo`, `SubInventoryInfo`, `SkillBookInfo`, `ShoulderArmorInfo`, `RingInfo`, `PotionInfo`, `PetItemInfo`, `PetFoodInfo`, `PetEnchantItemInfo`, `NecklaceInfo`, `MoneyInfo`, `MineInfo`, `MagazineInfo`, `LearningItemInfo`, `KeyInfo`, `HolyWaterInfo`, `HelmInfo`, `GloveInfo`, `ETCInfo`, `EffectItemInfo`, `CodeSheetInfo`, `CoreZapInfo`, `ComposMeiInfo`, `CheckMoneyInfo`, `CarryingReceiverInfo`, `BombMaterialInfo`

### Special Items:
- `LarvaInfo`, `PupaInfo`, `MoonCardInfo`, `MotorcycleInfo`, `OustersSummonItemInfo`, `OustersWingItemInfo`, `VampireWingItemInfo`, `OustersTunningItemInfo`, `SlayerTunningItemInfo`, `VampireTunningItemInfo`
- `PersonaInfo`, `FasciaInfo`, `MittenInfo`, `DermisInfo`, `CommonQuestItemInfo`, `EtherealChainInfo`, `CueOfAdamInfo`, `ContractOfBloodInfo`
- `OustersHarmonicPendentInfo`

And more...

## Solution

### Automated Fix

Run the provided script to automatically add the `VolumeType` column to all affected tables:

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./scripts/fix/fix_volumetype_column.sh
```

This script will:
1. Check each table for the `VolumeType` column
2. Add it if missing (as `TINYINT UNSIGNED NOT NULL DEFAULT 0`)
3. Place it after the `Price` column (matching the query structure)
4. Report which tables were fixed, skipped, or had errors

### Manual Fix (if needed)

If you need to fix a specific table manually:

```sql
ALTER TABLE `TableNameInfo` 
ADD COLUMN `VolumeType` TINYINT UNSIGNED NOT NULL DEFAULT 0 
AFTER `Price`;
```

### Setting Correct Values

After adding the column, you'll need to set appropriate values. The `VolumeType` typically ranges from 0-6 (based on `MAX_VOLUME_TYPE = 7` in `VolumeInfo.h`).

You may need to:
1. Check your original database/VMs for the correct `VolumeType` values
2. Update the values using SQL UPDATE statements
3. Or restore from a backup that includes the correct schema

Example:
```sql
UPDATE WaterInfo SET VolumeType = 1 WHERE ItemType IN (0, 1, 2, 3, 4, 5, 6);
```

## Verification

After running the fix script, restart your gameserver and check:
1. No more `Unknown column 'VolumeType'` errors in `DBError.log`
2. Item-related `*Info` tables load successfully
3. Server initialization completes without critical errors

## Notes

- The script uses `DEFAULT 0` for all rows, which may not be correct for all items
- You may need to update `VolumeType` values from your original database
- This is a schema migration issue - the original database likely had this column, but it wasn't included in your table dumps

