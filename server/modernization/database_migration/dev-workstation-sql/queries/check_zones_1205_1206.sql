-- Check if zones 1205 and 1206 exist in ZoneInfo table
SELECT 
    ZoneID, 
    ZoneGroupID, 
    FullName, 
    ShortName, 
    SmpFileName, 
    SSIFilename 
FROM DARKEDEN.ZoneInfo 
WHERE ZoneID IN (1205, 1206);

-- Check if their ZoneGroup exists
SELECT DISTINCT
    zg.ZoneGroupID,
    COUNT(zi.ZoneID) as ZoneCount
FROM DARKEDEN.ZoneGroupInfo zg
LEFT JOIN DARKEDEN.ZoneInfo zi ON zg.ZoneGroupID = zi.ZoneGroupID
WHERE zi.ZoneID IN (1205, 1206)
GROUP BY zg.ZoneGroupID;

