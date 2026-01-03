-- Check all characters for test and gm accounts
SELECT '=== TEST ACCOUNT ===' as Info;
SELECT 'Slayer table:' as Info;
SELECT Race, Name, Slot FROM Slayer WHERE PlayerID = 'test' AND Active = 'ACTIVE';
SELECT 'Vampire table:' as Info;
SELECT Name, Slot FROM Vampire WHERE PlayerID = 'test' AND Active = 'ACTIVE';
SELECT 'Ousters table:' as Info;
SELECT Name, Slot FROM Ousters WHERE PlayerID = 'test' AND Active = 'ACTIVE';

SELECT '=== GM ACCOUNT ===' as Info;
SELECT 'Slayer table:' as Info;
SELECT Race, Name, Slot FROM Slayer WHERE PlayerID = 'gm' AND Active = 'ACTIVE';
SELECT 'Vampire table:' as Info;
SELECT Name, Slot FROM Vampire WHERE PlayerID = 'gm' AND Active = 'ACTIVE';
SELECT 'Ousters table:' as Info;
SELECT Name, Slot FROM Ousters WHERE PlayerID = 'gm' AND Active = 'ACTIVE';

