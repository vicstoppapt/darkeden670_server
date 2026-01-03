-- Modern MySQL 8 Schema for DarkEden v670 - USERINFO
-- Minimal schema based on server code requirements
-- Date: 2025-12-22

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET sql_mode = 'ONLY_FULL_GROUP_BY,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- LoginData table (from CLLoginHandler.cpp)
-- Stores login information for players
CREATE TABLE IF NOT EXISTS LoginData (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    LoginIP varchar(50) DEFAULT NULL,
    LoginDate datetime DEFAULT NULL,
    PRIMARY KEY (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- LoginPlayerData table (from LoginPlayer.cpp)
-- Stores detailed login records with IP, date, and time
CREATE TABLE IF NOT EXISTS LoginPlayerData (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    IP varchar(50) DEFAULT NULL,
    Date date DEFAULT NULL,
    Time time DEFAULT NULL,
    KEY idx_PlayerID (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- LogoutPlayerData table (from LoginPlayer.cpp)
-- Stores detailed logout records with IP, date, and time
CREATE TABLE IF NOT EXISTS LogoutPlayerData (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    IP varchar(50) DEFAULT NULL,
    Date date DEFAULT NULL,
    Time time DEFAULT NULL,
    KEY idx_PlayerID (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- UserStat table
-- Stores user statistics
CREATE TABLE IF NOT EXISTS UserStat (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    StatType varchar(50) DEFAULT NULL,
    StatValue int(11) DEFAULT 0,
    KEY idx_PlayerID (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- UserStatus table
-- Stores user status information
CREATE TABLE IF NOT EXISTS UserStatus (
    PlayerID varchar(15) NOT NULL DEFAULT '',
    Status varchar(50) DEFAULT NULL,
    Value varchar(255) DEFAULT NULL,
    PRIMARY KEY (PlayerID)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;
