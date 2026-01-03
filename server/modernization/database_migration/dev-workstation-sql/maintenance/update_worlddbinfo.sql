-- Update WorldDBInfo table for WSL setup
-- Based on gameserver.conf configuration:
-- Host: 127.0.0.1
-- DB: DARKEDEN
-- User: elcastle
-- Password: elca005
-- Port: 3306
-- Run this manually: mysql -u root -p < update_worlddbinfo.sql

-- Update all world entries to use localhost WSL configuration
UPDATE DARKEDEN.WorldDBInfo w SET
    w.Host = '127.0.0.1',
    w.DB = 'DARKEDEN',
    w.User = 'elcastle',
    w.Password = 'elca005',
    w.Port = 3306
WHERE w.WorldID IN (0, 1, 2, 3);

-- If table is empty, insert default entries
INSERT INTO DARKEDEN.WorldDBInfo (WorldID, Host, DB, User, Password, Port)
SELECT 0, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306
WHERE NOT EXISTS (SELECT 1 FROM DARKEDEN.WorldDBInfo w WHERE w.WorldID = 0);

INSERT INTO DARKEDEN.WorldDBInfo (WorldID, Host, DB, User, Password, Port)
SELECT 1, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306
WHERE NOT EXISTS (SELECT 1 FROM DARKEDEN.WorldDBInfo w WHERE w.WorldID = 1);

INSERT INTO DARKEDEN.WorldDBInfo (WorldID, Host, DB, User, Password, Port)
SELECT 2, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306
WHERE NOT EXISTS (SELECT 1 FROM DARKEDEN.WorldDBInfo w WHERE w.WorldID = 2);

INSERT INTO DARKEDEN.WorldDBInfo (WorldID, Host, DB, User, Password, Port)
SELECT 3, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306
WHERE NOT EXISTS (SELECT 1 FROM DARKEDEN.WorldDBInfo w WHERE w.WorldID = 3);

-- Display current configuration
SELECT 'Current WorldDBInfo Configuration:' AS Info;
SELECT w.* FROM DARKEDEN.WorldDBInfo w ORDER BY w.WorldID;

