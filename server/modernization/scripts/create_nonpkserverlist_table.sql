-- Create NonPKServerList table for DarkEden v670
-- Required by loginserver GameServerGroupInfoManager
-- Based on reference SQL structure

DROP TABLE IF EXISTS `NonPKServerList`;
CREATE TABLE `NonPKServerList` (
  `WorldID` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `ServerGroupID` tinyint(3) unsigned NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Note: This table is optional - can be empty if not needed

