-- Check ZoneGroup 2 and its zones
SELECT 'ZoneGroup 2 exists:' as Info;
SELECT * FROM DARKEDEN.ZoneGroupInfo WHERE ZoneGroupID = 2;

SELECT 'Zones in ZoneGroup 2:' as Info;
SELECT ZoneID, ZoneGroupID, FullName, ShortName, SmpFileName 
FROM DARKEDEN.ZoneInfo 
WHERE ZoneGroupID = 2 
ORDER BY ZoneID;

SELECT 'Total zones in ZoneGroup 2:' as Info;
SELECT COUNT(*) as TotalZones FROM DARKEDEN.ZoneInfo WHERE ZoneGroupID = 2;

