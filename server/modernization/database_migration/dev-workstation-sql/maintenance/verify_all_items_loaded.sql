-- Verify All Item Info Tables Exist and Have Data
-- This script checks that all required *Info tables exist and shows their row counts
-- Run this to ensure no items are missing from the database

-- Check all Info tables and their row counts
SELECT 
    'Info Tables' AS TableType,
    TABLE_NAME AS TableName,
    CASE 
        WHEN TABLE_NAME IN (
            'ARInfo', 'SwordInfo', 'TrouserInfo', 'BeltInfo', 'CrossInfo', 'BladeInfo',
            'BombInfo', 'BombMaterialInfo', 'BraceletInfo', 'CoatInfo', 'ETCInfo',
            'GloveInfo', 'HelmInfo', 'HolyWaterInfo', 'KeyInfo', 'LearningItemInfo',
            'MagazineInfo', 'MineInfo', 'MoneyInfo', 'MotorcycleInfo', 'NecklaceInfo',
            'PotionInfo', 'RingInfo', 'SGInfo', 'SMGInfo', 'ShieldInfo', 'ShoesInfo',
            'SRInfo', 'WaterInfo', 'VampireBraceletInfo', 'VampireNecklaceInfo',
            'VampireRingInfo', 'VampireCoatInfo', 'VampireETCInfo', 'VampireEarringInfo',
            'VampireWeaponInfo', 'VampireAmuletInfo', 'VampireCoupleRingInfo',
            'VampirePortalItemInfo', 'VampireTunningItemInfo', 'VampireWingItemInfo',
            'OustersArmsbandInfo', 'OustersBootsInfo', 'OustersChakramInfo',
            'OustersCircletInfo', 'OustersCoatInfo', 'OustersPendentInfo',
            'OustersRingInfo', 'OustersStoneInfo', 'OustersWristletInfo',
            'OustersHarmonicPendentInfo', 'OustersSummonItemInfo', 'OustersTunningItemInfo',
            'OustersWingItemInfo', 'SkullInfo', 'MaceInfo', 'SerumInfo',
            'SlayerPortalItemInfo', 'EventGiftBoxInfo', 'EventStarInfo', 'EventTreeInfo',
            'EventETCInfo', 'EventItemInfo', 'RelicInfo', 'QuestItemInfo',
            'BloodBibleInfo', 'CastleSymbolInfo', 'CoupleRingInfo', 'DyePotionInfo',
            'ResurrectItemInfo', 'MixingItemInfo', 'LarvaInfo', 'PupaInfo',
            'ComposMeiInfo', 'EffectItemInfo', 'CodeSheetInfo', 'MoonCardInfo',
            'SweeperInfo', 'PetItemInfo', 'PetFoodInfo', 'PetEnchantItemInfo',
            'LuckyBagInfo', 'SMSItemInfo', 'CoreZapInfo', 'TrapItemInfo',
            'WarItemInfo', 'CarryingReceiverInfo', 'ShoulderArmorInfo', 'DermisInfo',
            'PersonaInfo', 'FasciaInfo', 'MittenInfo', 'SubInventoryInfo',
            'CommonQuestItemInfo', 'EtherealChainInfo', 'CheckMoneyInfo', 'CueOfAdamInfo',
            'ContractOfBloodInfo', 'RankGemInfo', 'SkillBookInfo', 'SlayerTunningItemInfo',
            'EventBallInfo', 'CallNPCCardInfo'
        ) THEN 'REQUIRED'
        ELSE 'OPTIONAL'
    END AS Status,
    (SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES 
     WHERE TABLE_SCHEMA = 'DARKEDEN' AND TABLE_NAME = t.TABLE_NAME) AS TableExists,
    CASE 
        WHEN TABLE_NAME IN (
            SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES 
            WHERE TABLE_SCHEMA = 'DARKEDEN' AND TABLE_NAME = t.TABLE_NAME
        )
        THEN (SELECT COUNT(*) FROM DARKEDEN.t.TABLE_NAME)
        ELSE -1
    END AS RowCount
FROM INFORMATION_SCHEMA.TABLES t
WHERE TABLE_SCHEMA = 'DARKEDEN' 
  AND TABLE_NAME LIKE '%Info'
ORDER BY Status DESC, TableName;

-- Simpler version: Just check row counts for known Info tables
SELECT 'ARInfo' AS TableName, COUNT(*) AS RowCount FROM DARKEDEN.ARInfo
UNION ALL SELECT 'SwordInfo', COUNT(*) FROM DARKEDEN.SwordInfo
UNION ALL SELECT 'TrouserInfo', COUNT(*) FROM DARKEDEN.TrouserInfo
UNION ALL SELECT 'BeltInfo', COUNT(*) FROM DARKEDEN.BeltInfo
UNION ALL SELECT 'CrossInfo', COUNT(*) FROM DARKEDEN.CrossInfo
UNION ALL SELECT 'BladeInfo', COUNT(*) FROM DARKEDEN.BladeInfo
UNION ALL SELECT 'BombInfo', COUNT(*) FROM DARKEDEN.BombInfo
UNION ALL SELECT 'BombMaterialInfo', COUNT(*) FROM DARKEDEN.BombMaterialInfo
UNION ALL SELECT 'BraceletInfo', COUNT(*) FROM DARKEDEN.BraceletInfo
UNION ALL SELECT 'CoatInfo', COUNT(*) FROM DARKEDEN.CoatInfo
UNION ALL SELECT 'ETCInfo', COUNT(*) FROM DARKEDEN.ETCInfo
UNION ALL SELECT 'GloveInfo', COUNT(*) FROM DARKEDEN.GloveInfo
UNION ALL SELECT 'HelmInfo', COUNT(*) FROM DARKEDEN.HelmInfo
UNION ALL SELECT 'HolyWaterInfo', COUNT(*) FROM DARKEDEN.HolyWaterInfo
UNION ALL SELECT 'KeyInfo', COUNT(*) FROM DARKEDEN.KeyInfo
UNION ALL SELECT 'LearningItemInfo', COUNT(*) FROM DARKEDEN.LearningItemInfo
UNION ALL SELECT 'MagazineInfo', COUNT(*) FROM DARKEDEN.MagazineInfo
UNION ALL SELECT 'MineInfo', COUNT(*) FROM DARKEDEN.MineInfo
UNION ALL SELECT 'MoneyInfo', COUNT(*) FROM DARKEDEN.MoneyInfo
UNION ALL SELECT 'MotorcycleInfo', COUNT(*) FROM DARKEDEN.MotorcycleInfo
UNION ALL SELECT 'NecklaceInfo', COUNT(*) FROM DARKEDEN.NecklaceInfo
UNION ALL SELECT 'PotionInfo', COUNT(*) FROM DARKEDEN.PotionInfo
UNION ALL SELECT 'RingInfo', COUNT(*) FROM DARKEDEN.RingInfo
UNION ALL SELECT 'SGInfo', COUNT(*) FROM DARKEDEN.SGInfo
UNION ALL SELECT 'SMGInfo', COUNT(*) FROM DARKEDEN.SMGInfo
UNION ALL SELECT 'ShieldInfo', COUNT(*) FROM DARKEDEN.ShieldInfo
UNION ALL SELECT 'ShoesInfo', COUNT(*) FROM DARKEDEN.ShoesInfo
UNION ALL SELECT 'SRInfo', COUNT(*) FROM DARKEDEN.SRInfo
UNION ALL SELECT 'WaterInfo', COUNT(*) FROM DARKEDEN.WaterInfo
UNION ALL SELECT 'VampireBraceletInfo', COUNT(*) FROM DARKEDEN.VampireBraceletInfo
UNION ALL SELECT 'VampireNecklaceInfo', COUNT(*) FROM DARKEDEN.VampireNecklaceInfo
UNION ALL SELECT 'VampireRingInfo', COUNT(*) FROM DARKEDEN.VampireRingInfo
UNION ALL SELECT 'VampireCoatInfo', COUNT(*) FROM DARKEDEN.VampireCoatInfo
UNION ALL SELECT 'VampireETCInfo', COUNT(*) FROM DARKEDEN.VampireETCInfo
UNION ALL SELECT 'SerumInfo', COUNT(*) FROM DARKEDEN.SerumInfo
ORDER BY TableName;

