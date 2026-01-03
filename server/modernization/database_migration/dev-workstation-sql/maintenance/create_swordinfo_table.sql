-- Create SwordInfo table
-- This table is required for SwordInfoManager to function

DROP TABLE IF EXISTS `SwordInfo`;

CREATE TABLE `SwordInfo` (
  `ItemType` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `NextItemType` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `Name` varchar(30) NOT NULL DEFAULT '',
  `EName` varchar(30) NOT NULL DEFAULT '',
  `Price` int(10) unsigned NOT NULL DEFAULT '0',
  `Volume` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `Weight` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `Ratio` int(11) NOT NULL DEFAULT '0',
  `Durability` smallint(5) unsigned NOT NULL DEFAULT '0',
  `minDamage` smallint(5) unsigned NOT NULL DEFAULT '0',
  `maxDamage` smallint(5) unsigned NOT NULL DEFAULT '0',
  `ToHitBonus` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `Range` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `Speed` smallint(5) unsigned NOT NULL DEFAULT '0',
  `ReqAbility` varchar(50) NOT NULL DEFAULT '',
  `MaxSilver` smallint(5) unsigned NOT NULL DEFAULT '0',
  `ItemLevel` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `CriticalBonus` int(10) unsigned NOT NULL DEFAULT '0',
  `DefaultOption` varchar(50) NOT NULL DEFAULT '',
  `UpgradeCrashPercent` tinyint(4) NOT NULL DEFAULT '0',
  `UpgradeRatio` smallint(6) NOT NULL DEFAULT '0',
  `NextOptionRatio` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `DowngradeRatio` smallint(6) NOT NULL DEFAULT '0',
  `Race` tinyint(1) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`ItemType`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

