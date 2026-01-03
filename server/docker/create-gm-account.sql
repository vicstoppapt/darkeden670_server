-- ============================================================
-- DarkEden v670 - Create GM Account Script
-- ============================================================
-- This script creates a Game Master (GM) account
-- ============================================================

USE DARKEDEN;

-- ============================================================
-- GM Account Information
-- ============================================================
-- Username: gm
-- Password: gm123
-- Author: 1 (GM level)
-- ============================================================

-- Check if account already exists
SELECT 'Checking for existing GM account...' AS Status;
SELECT COUNT(*) AS ExistingAccounts FROM Player WHERE PlayerID = 'gm';

-- Create GM account
INSERT INTO Player (
    PlayerID,
    Password,
    Name,
    Sex,
    SSN,
    Telephone,
    Cellular,
    ZipCode,
    Address,
    Nation,
    Email,
    Homepage,
    Profile,
    Pub,
    CurrentWorldID,
    CurrentServerGroupID,
    LogOn,
    Access,
    SpecialEventCount,
    Number,
    IYear,
    IMonth,
    IDay,
    Event,
    LoginIP,
    MacAddress,
    LastSlot,
    creation_date,
    CurrentLoginServerID,
    PayType,
    PayPlayDate,
    PayPlayHours,
    PayPlayFlag,
    LastLoginDate,
    LastLogoutDate,
    BillingUserKey,
    SuggestCID,
    Author,
    FamilyPayPlayDate,
    mailing,
    oldplayerid
) VALUES (
    'gm',
    PASSWORD('gm123'),
    'GameMaster',
    'MALE',
    '9999999999999',
    NULL,
    NULL,
    NULL,
    NULL,
    1,
    'gm@darkeden.com',
    NULL,
    NULL,
    'PRIVATE',
    1,
    0,
    'LOGOFF',
    'ALLOW',
    0,
    0,
    0,
    0,
    0,
    '',
    '0.0.0.0',
    '00-00-00-00-00-00',
    0,
    CURDATE(),
    0,
    0,
    '2002-07-15 00:00:00',
    0,
    0,
    CURDATE(),
    '0000-00-00 00:00:00',
    0,
    '',
    1,
    '2002-07-15 00:00:00',
    'Y',
    NULL
) ON DUPLICATE KEY UPDATE
    Password = PASSWORD('gm123'),
    Author = 1,
    Access = 'ALLOW';

SELECT 'GM account created/updated successfully!' AS Status;
SELECT 'Username: gm' AS Info;
SELECT 'Password: gm123' AS Info;
SELECT 'Author Level: 1 (GM)' AS Info;

