-- Create SSStringPool table for DarkEden v670
-- Required by sharedserver StringPool::load()
USE DARKEDEN;

DROP TABLE IF EXISTS `SSStringPool`;
CREATE TABLE `SSStringPool` (
  `ID` int(11) NOT NULL DEFAULT '0',
  `String` text NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert minimal data (based on reference SQL)
INSERT INTO `SSStringPool` VALUES 
(0,'Missing String 0'),
(1,'Missing String 1'),
(2,'Missing String 2'),
(3,'Missing String 3'),
(4,'Missing String 4'),
(5,'Missing String 5'),
(6,'Missing String 6'),
(7,'Missing String 7'),
(8,'Missing String 8'),
(9,'Missing String 9');

