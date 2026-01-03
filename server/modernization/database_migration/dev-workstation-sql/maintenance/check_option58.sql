-- Check option 58's ReqAbility field
SELECT 
    OptionType,
    Name,
    LENGTH(ReqAbility) as ReqAbilityLength,
    HEX(ReqAbility) as ReqAbilityHex,
    SUBSTRING(ReqAbility, 1, 100) as ReqAbilityPreview,
    ReqAbility IS NULL as IsNull
FROM OptionInfo 
WHERE OptionType = 58;

-- Check if there are any problematic ReqAbility fields
SELECT 
    OptionType,
    Name,
    LENGTH(ReqAbility) as ReqAbilityLength
FROM OptionInfo 
WHERE LENGTH(ReqAbility) > 1000 OR ReqAbility IS NULL
ORDER BY LENGTH(ReqAbility) DESC;

