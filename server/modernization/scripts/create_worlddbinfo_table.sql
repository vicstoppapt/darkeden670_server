-- Create WorldDBInfo table for DarkEden v670
-- This table stores database connection information for different worlds

DROP TABLE IF EXISTS `WorldDBInfo`;
CREATE TABLE `WorldDBInfo` (
  `WorldID` int(10) unsigned NOT NULL DEFAULT '0',
  `Host` varchar(20) NOT NULL DEFAULT '',
  `DB` varchar(15) NOT NULL DEFAULT '',
  `User` varchar(15) NOT NULL DEFAULT '',
  `Password` varchar(20) NOT NULL DEFAULT '',
  `Port` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`WorldID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default data for all worlds
-- Update IP addresses to match your setup (127.0.0.1 for localhost)
LOCK TABLES `WorldDBInfo` WRITE;
INSERT INTO `WorldDBInfo` VALUES (0,'127.0.0.1','DARKEDEN','elcastle','elca005',3306);
INSERT INTO `WorldDBInfo` VALUES (1,'127.0.0.1','DARKEDEN','elcastle','elca005',3306);
INSERT INTO `WorldDBInfo` VALUES (2,'127.0.0.1','DARKEDEN','elcastle','elca005',3306);
INSERT INTO `WorldDBInfo` VALUES (3,'127.0.0.1','DARKEDEN','elcastle','elca005',3306);
UNLOCK TABLES;

