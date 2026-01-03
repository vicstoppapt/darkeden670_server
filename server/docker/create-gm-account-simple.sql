-- ============================================================
-- DarkEden v670 - Create GM Account (Simplified)
-- ============================================================
-- Username: gm
-- Password: gm123
-- Author: 1 (GM)
-- ============================================================

USE DARKEDEN;

-- Delete if exists
DELETE FROM Player WHERE PlayerID = 'gm';

-- Insert GM account with minimal required fields
INSERT INTO Player (
    PlayerID, Password, Name, Sex, SSN, Pub,
    CurrentWorldID, CurrentServerGroupID, LogOn, Access,
    SpecialEventCount, Number, IYear, IMonth, IDay, Event,
    LoginIP, MacAddress, LastSlot, creation_date,
    CurrentLoginServerID, PayType, PayPlayDate,
    PayPlayHours, PayPlayFlag, LastLoginDate, LastLogoutDate,
    BillingUserKey, SuggestCID, Author, FamilyPayPlayDate, mailing, oldplayerid
) VALUES (
    'gm',
    '*E6CC90B878B948C35E92B003C792C46C58C4AF40',
    'GameMaster',
    'MALE',
    '9999999999999',
    'PRIVATE',
    1, 0, 'LOGOFF', 'ALLOW',
    0, 0, 0, 0, 0, '',
    '0.0.0.0', '00-00-00-00-00-00', 0, CURDATE(),
    0, 0, '2002-07-15 00:00:00',
    0, 0, CURDATE(), '0000-00-00 00:00:00',
    0, '', 1, '2002-07-15 00:00:00', 'Y', ''
);

SELECT 'GM account created!' AS Status;
SELECT 'Username: gm' AS Info;
SELECT 'Password: gm123' AS Info;
SELECT 'Author Level: 1 (GM)' AS Info;
SELECT 'Note: Password hash is from existing account. Change password via client registration.' AS Note;

