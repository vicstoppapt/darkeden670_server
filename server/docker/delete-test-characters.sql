-- Delete test characters from gm and test accounts
-- This script removes Slayer and Vampire characters that are causing crashes

-- Delete Slayer characters
DELETE FROM Slayer WHERE PlayerID IN ('gm', 'test') AND Active = 'ACTIVE';

-- Delete Vampire characters  
DELETE FROM Vampire WHERE PlayerID IN ('gm', 'test') AND Active = 'ACTIVE';

-- Verify deletion
SELECT 'Slayer characters remaining:' as Info;
SELECT PlayerID, Name, Slot, Active FROM Slayer WHERE PlayerID IN ('gm', 'test');

SELECT 'Vampire characters remaining:' as Info;
SELECT PlayerID, Name, Slot, Active FROM Vampire WHERE PlayerID IN ('gm', 'test');

SELECT 'Ousters characters (should remain):' as Info;
SELECT PlayerID, Name, Slot, Active FROM Ousters WHERE PlayerID IN ('gm', 'test') AND Active = 'ACTIVE';

