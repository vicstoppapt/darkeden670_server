-- Create GuildMember table for DarkEden v670
-- Required by sharedserver GuildManager
-- Based on reference SQL structure
-- Note: Rank is a reserved word in MySQL 8, so it's escaped in queries

DROP TABLE IF EXISTS `GuildMember`;
CREATE TABLE `GuildMember` (
  `GuildID` int(10) unsigned NOT NULL DEFAULT '0',
  `Name` varchar(10) NOT NULL DEFAULT '',
  `Rank` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `Intro` text NOT NULL,
  `ExpireDate` varchar(7) NOT NULL DEFAULT '',
  `RequestDateTime` datetime DEFAULT '0000-00-00 00:00:00',
  `LogOn` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Name`),
  KEY `IDX_GuildID` (`GuildID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Note: Table can be empty initially

