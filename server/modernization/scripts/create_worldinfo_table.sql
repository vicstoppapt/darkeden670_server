-- Create WorldInfo table for DarkEden v670
-- Required by loginserver GameWorldInfoManager
-- Based on reference SQL structure

DROP TABLE IF EXISTS `WorldInfo`;
CREATE TABLE `WorldInfo` (
  `ID` int(10) unsigned NOT NULL DEFAULT '0',
  `Name` char(20) NOT NULL DEFAULT '',
  `Stat` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `IDX_GameServerGroupInfo1` (`Name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default data (based on reference SQL - adjust name as needed)
INSERT INTO `WorldInfo` VALUES (1,'DefaultWorld',0);

