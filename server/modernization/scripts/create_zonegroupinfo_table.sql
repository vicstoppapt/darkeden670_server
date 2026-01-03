-- Create ZoneGroupInfo table for DarkEden v670
-- Required by loginserver ZoneGroupInfoManager
-- Based on reference SQL structure

DROP TABLE IF EXISTS `ZoneGroupInfo`;
CREATE TABLE `ZoneGroupInfo` (
  `ZoneGroupID` smallint(6) NOT NULL DEFAULT '0',
  `ServerID` smallint(6) NOT NULL DEFAULT '0',
  PRIMARY KEY (`ZoneGroupID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default data (based on reference SQL)
INSERT INTO `ZoneGroupInfo` VALUES (1,1),(2,1);

