-- ============================================================
-- DarkEden v670 - Create Test Account (Simplified)
-- ============================================================
-- Username: test
-- Password: test123
-- ============================================================

USE DARKEDEN;

-- Delete if exists
DELETE FROM Player WHERE PlayerID = 'test';

-- Insert test account with minimal required fields
INSERT INTO Player (
    PlayerID, Password, Name, Sex, SSN, Pub,
    CurrentWorldID, CurrentServerGroupID, LogOn, Access,
    SpecialEventCount, Number, IYear, IMonth, IDay, Event,
    LoginIP, MacAddress, LastSlot, creation_date,
    CurrentLoginServerID, PayType, PayPlayDate,
    PayPlayHours, PayPlayFlag, LastLoginDate, LastLogoutDate,
    BillingUserKey, SuggestCID, Author, FamilyPayPlayDate, mailing, oldplayerid
) VALUES (
    'test',
    '*E6CC90B878B948C35E92B003C792C46C58C4AF40',
    'TestPlayer',
    'MALE',
    '1234567890123',
    'PRIVATE',
    1, 0, 'LOGOFF', 'ALLOW',
    0, 0, 0, 0, 0, '',
    '0.0.0.0', '00-00-00-00-00-00', 0, CURDATE(),
    0, 0, '2002-07-15 00:00:00',
    0, 0, CURDATE(), '0000-00-00 00:00:00',
    0, '', 2, '2002-07-15 00:00:00', 'Y', ''
);

SELECT 'Test account created!' AS Status;
SELECT 'Username: test' AS Info;
SELECT 'Password: test123' AS Info;
SELECT 'Note: Password hash is from existing account. Change password via client registration.' AS Note;

