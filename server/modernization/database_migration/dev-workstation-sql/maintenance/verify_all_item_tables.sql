-- Verify all required InfoManager tables exist in the database
-- This script checks if all tables that InfoManagers expect are present

USE DARKEDEN;

SELECT 'Checking for all required InfoManager tables...' AS Status;

-- List of all tables expected by InfoManagers (from code analysis)
SET @expected_tables = 'ARInfo,BeltInfo,BladeInfo,BloodBibleInfo,BombInfo,BombMaterialInfo,BraceletInfo,CallNPCCardInfo,CarryingReceiverInfo,CastleSymbolInfo,CheckMoneyInfo,CoatInfo,CodeSheetInfo,CommonQuestItemInfo,ComposMeiInfo,ContractOfBloodInfo,CoreZapInfo,CoupleRingInfo,CrossInfo,CueOfAdamInfo,DermisInfo,DyePotionInfo,ETCInfo,EffectItemInfo,EtherealChainInfo,EventBallInfo,EventETCInfo,EventGiftBoxInfo,EventItemInfo,EventStarInfo,EventTreeInfo,FasciaInfo,GloveInfo,HelmInfo,HolyWaterInfo,KeyInfo,LarvaInfo,LearningItemInfo,LuckyBagInfo,MaceInfo,MagazineInfo,MineInfo,MittenInfo,MixingItemInfo,MoneyInfo,MoonCardInfo,MotorcycleInfo,NecklaceInfo,OustersArmsbandInfo,OustersBootsInfo,OustersChakramInfo,OustersCircletInfo,OustersCoatInfo,OustersHarmonicPendentInfo,OustersPendentInfo,OustersRingInfo,OustersStoneInfo,OustersSummonItemInfo,OustersTunningItemInfo,OustersWingItemInfo,OustersWristletInfo,PersonaInfo,PetEnchantItemInfo,PetFoodInfo,PetItemInfo,PotionInfo,PupaInfo,QuestItemInfo,RankGemInfo,RelicInfo,ResurrectItemInfo,RingInfo,SGInfo,SMGInfo,SMSItemInfo,SRInfo,SerumInfo,ShieldInfo,ShoesInfo,ShoulderArmorInfo,SkillBookInfo,SkullInfo,SlayerPortalItemInfo,SlayerTunningItemInfo,SubInventoryInfo,SweeperInfo,SwordInfo,TrapItemInfo,TrouserInfo,VampireAmuletInfo,VampireBraceletInfo,VampireCoatInfo,VampireCoupleRingInfo,VampireETCInfo,VampireEarringInfo,VampireNecklaceInfo,VampirePortalItemInfo,VampireRingInfo,VampireTunningItemInfo,VampireWeaponInfo,VampireWingItemInfo,WarItemInfo,WaterInfo';

-- Check each table
SELECT 
    table_name AS TableName,
    CASE 
        WHEN table_name IS NOT NULL THEN 'EXISTS'
        ELSE 'MISSING'
    END AS Status,
    table_rows AS RowCount
FROM information_schema.tables 
WHERE table_schema = 'DARKEDEN' 
AND table_name IN (
    'ARInfo', 'BeltInfo', 'BladeInfo', 'BloodBibleInfo', 'BombInfo', 'BombMaterialInfo', 'BraceletInfo',
    'CallNPCCardInfo', 'CarryingReceiverInfo', 'CastleSymbolInfo', 'CheckMoneyInfo', 'CoatInfo', 'CodeSheetInfo',
    'CommonQuestItemInfo', 'ComposMeiInfo', 'ContractOfBloodInfo', 'CoreZapInfo', 'CoupleRingInfo', 'CrossInfo',
    'CueOfAdamInfo', 'DermisInfo', 'DyePotionInfo', 'ETCInfo', 'EffectItemInfo', 'EtherealChainInfo', 'EventBallInfo',
    'EventETCInfo', 'EventGiftBoxInfo', 'EventItemInfo', 'EventStarInfo', 'EventTreeInfo', 'FasciaInfo', 'GloveInfo',
    'HelmInfo', 'HolyWaterInfo', 'KeyInfo', 'LarvaInfo', 'LearningItemInfo', 'LuckyBagInfo', 'MaceInfo',
    'MagazineInfo', 'MineInfo', 'MittenInfo', 'MixingItemInfo', 'MoneyInfo', 'MoonCardInfo', 'MotorcycleInfo',
    'NecklaceInfo', 'OustersArmsbandInfo', 'OustersBootsInfo', 'OustersChakramInfo', 'OustersCircletInfo',
    'OustersCoatInfo', 'OustersHarmonicPendentInfo', 'OustersPendentInfo', 'OustersRingInfo', 'OustersStoneInfo',
    'OustersSummonItemInfo', 'OustersTunningItemInfo', 'OustersWingItemInfo', 'OustersWristletInfo', 'PersonaInfo',
    'PetEnchantItemInfo', 'PetFoodInfo', 'PetItemInfo', 'PotionInfo', 'PupaInfo', 'QuestItemInfo', 'RankGemInfo',
    'RelicInfo', 'ResurrectItemInfo', 'RingInfo', 'SGInfo', 'SMGInfo', 'SMSItemInfo', 'SRInfo', 'SerumInfo',
    'ShieldInfo', 'ShoesInfo', 'ShoulderArmorInfo', 'SkillBookInfo', 'SkullInfo', 'SlayerPortalItemInfo',
    'SlayerTunningItemInfo', 'SubInventoryInfo', 'SweeperInfo', 'SwordInfo', 'TrapItemInfo', 'TrouserInfo',
    'VampireAmuletInfo', 'VampireBraceletInfo', 'VampireCoatInfo', 'VampireCoupleRingInfo', 'VampireETCInfo',
    'VampireEarringInfo', 'VampireNecklaceInfo', 'VampirePortalItemInfo', 'VampireRingInfo', 'VampireTunningItemInfo',
    'VampireWeaponInfo', 'VampireWingItemInfo', 'WarItemInfo', 'WaterInfo'
)
ORDER BY table_name;

-- Find missing tables
SELECT 'MISSING TABLES:' AS Status;
SELECT expected_table AS MissingTable
FROM (
    SELECT 'ARInfo' AS expected_table UNION ALL
    SELECT 'BeltInfo' UNION ALL SELECT 'BladeInfo' UNION ALL SELECT 'BloodBibleInfo' UNION ALL
    SELECT 'BombInfo' UNION ALL SELECT 'BombMaterialInfo' UNION ALL SELECT 'BraceletInfo' UNION ALL
    SELECT 'CallNPCCardInfo' UNION ALL SELECT 'CarryingReceiverInfo' UNION ALL SELECT 'CastleSymbolInfo' UNION ALL
    SELECT 'CheckMoneyInfo' UNION ALL SELECT 'CoatInfo' UNION ALL SELECT 'CodeSheetInfo' UNION ALL
    SELECT 'CommonQuestItemInfo' UNION ALL SELECT 'ComposMeiInfo' UNION ALL SELECT 'ContractOfBloodInfo' UNION ALL
    SELECT 'CoreZapInfo' UNION ALL SELECT 'CoupleRingInfo' UNION ALL SELECT 'CrossInfo' UNION ALL
    SELECT 'CueOfAdamInfo' UNION ALL SELECT 'DermisInfo' UNION ALL SELECT 'DyePotionInfo' UNION ALL
    SELECT 'ETCInfo' UNION ALL SELECT 'EffectItemInfo' UNION ALL SELECT 'EtherealChainInfo' UNION ALL
    SELECT 'EventBallInfo' UNION ALL SELECT 'EventETCInfo' UNION ALL SELECT 'EventGiftBoxInfo' UNION ALL
    SELECT 'EventItemInfo' UNION ALL SELECT 'EventStarInfo' UNION ALL SELECT 'EventTreeInfo' UNION ALL
    SELECT 'FasciaInfo' UNION ALL SELECT 'GloveInfo' UNION ALL SELECT 'HelmInfo' UNION ALL
    SELECT 'HolyWaterInfo' UNION ALL SELECT 'KeyInfo' UNION ALL SELECT 'LarvaInfo' UNION ALL
    SELECT 'LearningItemInfo' UNION ALL SELECT 'LuckyBagInfo' UNION ALL SELECT 'MaceInfo' UNION ALL
    SELECT 'MagazineInfo' UNION ALL SELECT 'MineInfo' UNION ALL SELECT 'MittenInfo' UNION ALL
    SELECT 'MixingItemInfo' UNION ALL SELECT 'MoneyInfo' UNION ALL SELECT 'MoonCardInfo' UNION ALL
    SELECT 'MotorcycleInfo' UNION ALL SELECT 'NecklaceInfo' UNION ALL SELECT 'OustersArmsbandInfo' UNION ALL
    SELECT 'OustersBootsInfo' UNION ALL SELECT 'OustersChakramInfo' UNION ALL SELECT 'OustersCircletInfo' UNION ALL
    SELECT 'OustersCoatInfo' UNION ALL SELECT 'OustersHarmonicPendentInfo' UNION ALL SELECT 'OustersPendentInfo' UNION ALL
    SELECT 'OustersRingInfo' UNION ALL SELECT 'OustersStoneInfo' UNION ALL SELECT 'OustersSummonItemInfo' UNION ALL
    SELECT 'OustersTunningItemInfo' UNION ALL SELECT 'OustersWingItemInfo' UNION ALL SELECT 'OustersWristletInfo' UNION ALL
    SELECT 'PersonaInfo' UNION ALL SELECT 'PetEnchantItemInfo' UNION ALL SELECT 'PetFoodInfo' UNION ALL
    SELECT 'PetItemInfo' UNION ALL SELECT 'PotionInfo' UNION ALL SELECT 'PupaInfo' UNION ALL
    SELECT 'QuestItemInfo' UNION ALL SELECT 'RankGemInfo' UNION ALL SELECT 'RelicInfo' UNION ALL
    SELECT 'ResurrectItemInfo' UNION ALL SELECT 'RingInfo' UNION ALL SELECT 'SGInfo' UNION ALL
    SELECT 'SMGInfo' UNION ALL SELECT 'SMSItemInfo' UNION ALL SELECT 'SRInfo' UNION ALL
    SELECT 'SerumInfo' UNION ALL SELECT 'ShieldInfo' UNION ALL SELECT 'ShoesInfo' UNION ALL
    SELECT 'ShoulderArmorInfo' UNION ALL SELECT 'SkillBookInfo' UNION ALL SELECT 'SkullInfo' UNION ALL
    SELECT 'SlayerPortalItemInfo' UNION ALL SELECT 'SlayerTunningItemInfo' UNION ALL SELECT 'SubInventoryInfo' UNION ALL
    SELECT 'SweeperInfo' UNION ALL SELECT 'SwordInfo' UNION ALL SELECT 'TrapItemInfo' UNION ALL
    SELECT 'TrouserInfo' UNION ALL SELECT 'VampireAmuletInfo' UNION ALL SELECT 'VampireBraceletInfo' UNION ALL
    SELECT 'VampireCoatInfo' UNION ALL SELECT 'VampireCoupleRingInfo' UNION ALL SELECT 'VampireETCInfo' UNION ALL
    SELECT 'VampireEarringInfo' UNION ALL SELECT 'VampireNecklaceInfo' UNION ALL SELECT 'VampirePortalItemInfo' UNION ALL
    SELECT 'VampireRingInfo' UNION ALL SELECT 'VampireTunningItemInfo' UNION ALL SELECT 'VampireWeaponInfo' UNION ALL
    SELECT 'VampireWingItemInfo' UNION ALL SELECT 'WarItemInfo' UNION ALL SELECT 'WaterInfo'
) AS expected
WHERE expected_table NOT IN (
    SELECT table_name FROM information_schema.tables WHERE table_schema = 'DARKEDEN'
)
ORDER BY expected_table;

-- Summary
SELECT 
    COUNT(*) AS TotalTablesFound,
    103 AS TotalTablesExpected,
    (103 - COUNT(*)) AS MissingTablesCount,
    CASE 
        WHEN COUNT(*) = 103 THEN 'ALL TABLES EXIST ✅'
        ELSE CONCAT((103 - COUNT(*)), ' tables missing')
    END AS Status
FROM information_schema.tables 
WHERE table_schema = 'DARKEDEN' 
AND table_name IN (
    'ARInfo', 'BeltInfo', 'BladeInfo', 'BloodBibleInfo', 'BombInfo', 'BombMaterialInfo', 'BraceletInfo',
    'CallNPCCardInfo', 'CarryingReceiverInfo', 'CastleSymbolInfo', 'CheckMoneyInfo', 'CoatInfo', 'CodeSheetInfo',
    'CommonQuestItemInfo', 'ComposMeiInfo', 'ContractOfBloodInfo', 'CoreZapInfo', 'CoupleRingInfo', 'CrossInfo',
    'CueOfAdamInfo', 'DermisInfo', 'DyePotionInfo', 'ETCInfo', 'EffectItemInfo', 'EtherealChainInfo', 'EventBallInfo',
    'EventETCInfo', 'EventGiftBoxInfo', 'EventItemInfo', 'EventStarInfo', 'EventTreeInfo', 'FasciaInfo', 'GloveInfo',
    'HelmInfo', 'HolyWaterInfo', 'KeyInfo', 'LarvaInfo', 'LearningItemInfo', 'LuckyBagInfo', 'MaceInfo',
    'MagazineInfo', 'MineInfo', 'MittenInfo', 'MixingItemInfo', 'MoneyInfo', 'MoonCardInfo', 'MotorcycleInfo',
    'NecklaceInfo', 'OustersArmsbandInfo', 'OustersBootsInfo', 'OustersChakramInfo', 'OustersCircletInfo',
    'OustersCoatInfo', 'OustersHarmonicPendentInfo', 'OustersPendentInfo', 'OustersRingInfo', 'OustersStoneInfo',
    'OustersSummonItemInfo', 'OustersTunningItemInfo', 'OustersWingItemInfo', 'OustersWristletInfo', 'PersonaInfo',
    'PetEnchantItemInfo', 'PetFoodInfo', 'PetItemInfo', 'PotionInfo', 'PupaInfo', 'QuestItemInfo', 'RankGemInfo',
    'RelicInfo', 'ResurrectItemInfo', 'RingInfo', 'SGInfo', 'SMGInfo', 'SMSItemInfo', 'SRInfo', 'SerumInfo',
    'ShieldInfo', 'ShoesInfo', 'ShoulderArmorInfo', 'SkillBookInfo', 'SkullInfo', 'SlayerPortalItemInfo',
    'SlayerTunningItemInfo', 'SubInventoryInfo', 'SweeperInfo', 'SwordInfo', 'TrapItemInfo', 'TrouserInfo',
    'VampireAmuletInfo', 'VampireBraceletInfo', 'VampireCoatInfo', 'VampireCoupleRingInfo', 'VampireETCInfo',
    'VampireEarringInfo', 'VampireNecklaceInfo', 'VampirePortalItemInfo', 'VampireRingInfo', 'VampireTunningItemInfo',
    'VampireWeaponInfo', 'VampireWingItemInfo', 'WarItemInfo', 'WaterInfo'
);

