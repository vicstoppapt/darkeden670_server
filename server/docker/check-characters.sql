SELECT 'Slayer characters:' as Info;
SELECT PlayerID, Name, Race, Slot, Active FROM Slayer WHERE PlayerID IN ('gm', 'test');

SELECT 'Vampire characters:' as Info;
SELECT PlayerID, Name, Slot, Active FROM Vampire WHERE PlayerID IN ('gm', 'test');

SELECT 'Ousters characters:' as Info;
SELECT PlayerID, Name, Slot, Active FROM Ousters WHERE PlayerID IN ('gm', 'test');

SELECT 'FlagSet (character links):' as Info;
SELECT PlayerID, Name, Race, Slot, ServerGroupID, Active FROM FlagSet WHERE PlayerID IN ('gm', 'test');

