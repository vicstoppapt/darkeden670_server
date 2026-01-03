-- ============================================================
-- DarkEden v670 - Create Test Account Script
-- ============================================================
-- This script creates a test account for game testing
-- ============================================================

USE DARKEDEN;

-- ============================================================
-- Account Information
-- ============================================================
-- Username: test
-- Password: test123
-- ============================================================

-- Check if account already exists
SELECT 'Checking for existing account...' AS Status;
SELECT COUNT(*) AS ExistingAccounts FROM Player WHERE PlayerID = 'test';

-- Create test account (normal user)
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
    'test',
    PASSWORD('test123'),
    'TestPlayer',
    'MALE',
    '1234567890123',
    NULL,
    NULL,
    NULL,
    NULL,
    1,
    'test@darkeden.com',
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
    2,
    '2002-07-15 00:00:00',
    'Y',
    NULL
) ON DUPLICATE KEY UPDATE
    Password = PASSWORD('test123'),
    Access = 'ALLOW';

SELECT 'Test account created/updated successfully!' AS Status;
SELECT 'Username: test' AS Info;
SELECT 'Password: test123' AS Info;

