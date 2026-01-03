-- Create ZoneInfo table for DarkEden v670
-- Required by loginserver ZoneInfoManager
-- Based on reference SQL structure

DROP TABLE IF EXISTS `ZoneInfo`;
CREATE TABLE `ZoneInfo` (
  `ZoneID` smallint(5) unsigned NOT NULL DEFAULT '0',
  `ZoneGroupID` smallint(5) unsigned NOT NULL DEFAULT '0',
  `Type` enum('NORMAL_FIELD','NORMAL_DUNGEON','SLAYER_GUILD','RESERVED_SLAYER_GUILD','PC_VAMPIRE_LAIR','NPC_VAMPIRE_LAIR','NPC_HOME','NPC_SHOP','RANDOM_MAP','CASTLE') NOT NULL DEFAULT 'NORMAL_FIELD',
  `Level` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `AccessMode` enum('PUBLIC','PRIVATE') NOT NULL DEFAULT 'PUBLIC',
  `OwnerId` varchar(20) DEFAULT NULL,
  `MonsterList` text,
  `EventMonsterList` text,
  `SResurrectZoneID` int(11) NOT NULL DEFAULT '0',
  `SResurrectX` int(11) NOT NULL DEFAULT '0',
  `SResurrectY` int(11) NOT NULL DEFAULT '0',
  `VResurrectZoneID` int(11) NOT NULL DEFAULT '0',
  `VResurrectX` int(11) NOT NULL DEFAULT '0',
  `VResurrectY` int(11) NOT NULL DEFAULT '0',
  `OResurrectZoneID` int(11) NOT NULL DEFAULT '0',
  `OResurrectX` int(11) NOT NULL DEFAULT '0',
  `OResurrectY` int(11) NOT NULL DEFAULT '0',
  `SmpFileName` varchar(40) NOT NULL DEFAULT '',
  `SsiFileName` varchar(40) NOT NULL DEFAULT '',
  `FullName` varchar(40) NOT NULL DEFAULT '',
  `ShortName` varchar(40) NOT NULL DEFAULT '',
  `PayPlayZone` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `PremiumZone` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `PKZone` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `NoPortalZone` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `HolyLand` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `Available` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `OpenLevel` tinyint(3) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`ZoneID`),
  KEY `ZoneInfo_ZoneGroupID` (`ZoneGroupID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Note: This creates an empty table structure.
-- To populate with data, either:
-- 1. Import from reference SQL (server-master/initdb/DARKEDEN.sql)
-- 2. Let the game populate it as zones are accessed
-- The loginserver only needs the structure to query ZoneID and ZoneGroupID.

