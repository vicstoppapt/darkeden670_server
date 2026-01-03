-- Create SweeperBonusInfo table
-- This table is required for SweeperBonusManager to function

DROP TABLE IF EXISTS `SweeperBonusInfo`;

CREATE TABLE `SweeperBonusInfo` (
  `Type` int(11) NOT NULL DEFAULT '0',
  `Name` varchar(30) NOT NULL DEFAULT '',
  `OptionList` text NOT NULL,
  `OwnerRace` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `Level` tinyint(3) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`Type`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Insert default data
INSERT INTO `SweeperBonusInfo` VALUES 
  (0,'M-03-01','ATTR+2',1,0),
  (1,'M-03-02','HP+9,HP+9',1,0),
  (2,'M-03-03','DAM+3',1,0),
  (3,'M-03-04','INT+7,DEX+7',1,1),
  (4,'M-03-05','HP+5,HP+5,HP+9,HP+9',1,1),
  (5,'M-03-06','TRANS',1,1),
  (6,'M-03-07','MDAM+10',1,2),
  (7,'M-03-08','INT+7,STR+7',1,2),
  (8,'M-03-09','HPSTL+5,HPSTL+5,HPSTL+5',1,2),
  (9,'M-03-10','PDAM+10',1,3),
  (10,'M-03-11','RES+4',1,3),
  (11,'M-03-12','VIS+5,ATTR+2,ATTR+2',1,3);

