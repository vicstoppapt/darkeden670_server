-- Populate ZoneInfo table with minimal data required for sharedserver startup
-- This provides at least one row so ResurrectLocationManager::load() doesn't fail
USE DARKEDEN;

-- Insert a minimal default zone entry
-- Based on reference SQL: ZoneID 12 is a common starting zone
-- Fields: ZoneID, ZoneGroupID, Type, Level, AccessMode, OwnerId, MonsterList, EventMonsterList,
--         SResurrectZoneID, SResurrectX, SResurrectY,
--         VResurrectZoneID, VResurrectX, VResurrectY,
--         OResurrectZoneID, OResurrectX, OResurrectY,
--         SmpFileName, SsiFileName, FullName, ShortName,
--         PayPlayZone, PremiumZone, PKZone, NoPortalZone, HolyLand, Available, OpenLevel
INSERT INTO `ZoneInfo` VALUES 
(12, 2, 'NORMAL_FIELD', 0, 'PUBLIC', NULL, '', '', 12, 116, 145, 1003, 65, 70, 1311, 24, 73, 'eslania_NW.smp', 'eslania_NW.ssi', 'eslania_NW', 'NW', 0, 1, 0, 0, 0, 1, 0),
(13, 2, 'NORMAL_FIELD', 0, 'PUBLIC', NULL, '', '', 12, 116, 145, 1003, 65, 70, 1311, 24, 73, 'eslania_NE.smp', 'eslania_NE.ssi', 'eslania_NE', 'NE', 0, 1, 0, 0, 0, 1, 0),
(1003, 1, 'NPC_VAMPIRE_LAIR', 4, 'PUBLIC', NULL, '', '', 12, 116, 145, 1003, 65, 70, 1311, 24, 73, 'vampire_village.smp', 'vampire_village.ssi', 'Vampire Village', 'VV', 0, 1, 0, 0, 0, 1, 0),
(1311, 2, 'NPC_SHOP', 4, 'PUBLIC', NULL, '', '', 12, 116, 145, 1003, 65, 70, 1311, 24, 73, 'ousters_village.smp', 'ousters_village.ssi', 'Ousters Village', 'OV', 0, 1, 0, 0, 0, 1, 0);

