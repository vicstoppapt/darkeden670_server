-- Check which InfoManager tables are missing from the database
-- Based on ItemInfoManager.cpp and DARKEDEN.sql

-- These InfoManagers are referenced in ItemInfoManager.cpp but may be missing tables:
-- CommonQuestItemInfo
-- CheckMoneyInfo  
-- CueOfAdamInfo
-- ContractOfBloodInfo
-- VampireWingItemInfo
-- OustersWingItemInfo
-- SlayerTunningItemInfo
-- VampireTunningItemInfo
-- OustersTunningItemInfo
-- CallNPCCardInfo
-- OustersHarmonicPendentInfo
-- EventBallInfo

SELECT 'Checking for missing InfoManager tables...' AS Status;

-- Check if these tables exist
SELECT 
    CASE 
        WHEN COUNT(*) > 0 THEN CONCAT(table_name, ' EXISTS')
        ELSE CONCAT(table_name, ' MISSING')
    END AS Table_Status
FROM information_schema.tables 
WHERE table_schema = 'DARKEDEN' 
AND table_name IN (
    'CommonQuestItemInfo',
    'CheckMoneyInfo',
    'CueOfAdamInfo',
    'ContractOfBloodInfo',
    'VampireWingItemInfo',
    'OustersWingItemInfo',
    'SlayerTunningItemInfo',
    'VampireTunningItemInfo',
    'OustersTunningItemInfo',
    'CallNPCCardInfo',
    'OustersHarmonicPendentInfo',
    'EventBallInfo'
)
GROUP BY table_name;

