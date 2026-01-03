-- Update WorldDBInfo table for WSL setup
-- Run this manually: mysql -u root -p DARKEDEN < update_worlddbinfo_simple.sql

USE DARKEDEN;

-- Delete old entries if they have wrong configuration
-- Then insert correct ones
DELETE FROM WorldDBInfo WHERE WorldID IN (0, 1, 2, 3);

-- Insert correct WSL configuration for all worlds
INSERT INTO WorldDBInfo (WorldID, Host, DB, User, Password, Port) VALUES
(0, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306),
(1, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306),
(2, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306),
(3, '127.0.0.1', 'DARKEDEN', 'elcastle', 'elca005', 3306);

-- Verify the update
SELECT 'WorldDBInfo Updated:' AS Status;
SELECT * FROM WorldDBInfo ORDER BY WorldID;

