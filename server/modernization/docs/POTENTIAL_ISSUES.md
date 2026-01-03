# Potential Issues with Login Server

## Issues Already Fixed
1. ✅ Password hash truncation (SHA2 produces 64 chars, column is VARCHAR(41))
2. ✅ Exception handling to prevent server crashes
3. ✅ Missing LCLoginOK packet field initialization
4. ✅ Output stream flushing for immediate packet sending
5. ✅ Stub handlers replaced with full implementations

## Remaining Potential Issues

### 1. Database Password Format Mismatch
**Issue**: The password in the database might not match the query format.

**Check**: Verify the password is stored as `SUBSTRING(SHA2('test123', 256), 1, 41)`:
```sql
SELECT PlayerID, Password, LENGTH(Password) as PwdLen, 
       SUBSTRING(SHA2('test123', 256), 1, 41) as ExpectedHash,
       (Password = SUBSTRING(SHA2('test123', 256), 1, 41)) as Matches
FROM Player WHERE PlayerID='test';
```

**Fix**: If password doesn't match, update it:
```sql
UPDATE Player SET Password = SUBSTRING(SHA2('test123', 256), 1, 41) WHERE PlayerID = 'test';
```

### 2. Server Not Restarted with New Code
**Issue**: The logs show "not WebLogin" but none of the new debug messages, suggesting old code is running.

**Check**: Verify server was restarted after build:
```bash
docker compose restart loginserver
docker compose logs loginserver | tail -50
```

**Fix**: Restart the server to load the new binary.

### 3. checkNetMarbleClient Throwing Exception
**Issue**: `checkNetMarbleClient` uses `__END_CATCH` which re-throws exceptions. If it throws, it might be caught by outer handler before our try-catch.

**Check**: Look for exceptions in logs when `checkNetMarbleClient` is called.

**Fix**: Already wrapped in try-catch, but verify exceptions are being logged.

### 4. IP Allow/Block Checks
**Issue**: `isAllowIP` and `isBlockIP` query the database. If these queries fail or tables don't exist, they could cause issues.

**Behavior**:
- `isAllowIP`: Returns `true` (allow all) if `IPAllowFunc` table doesn't exist or `Enabled=0`
- `isBlockIP`: Returns `false` (not blocked) if no matches found

**Check**: Verify these tables exist and are properly configured:
```sql
SELECT * FROM IPAllowFunc LIMIT 1;
SELECT * FROM IPBlockInfo LIMIT 5;
SELECT * FROM IPAllowInfo LIMIT 5;
```

### 5. Special Character Validation
**Issue**: Lines 399-412 check for special characters (`'` and `\`) in ID and PASSWORD. If found, login fails with `INVALID_ID_PASSWORD`.

**Check**: Verify ID and password don't contain these characters.

### 6. Query Result Handling
**Issue**: If query returns 0 rows, `bNoPlayer` becomes true and `LCLoginError` is sent. However, if an exception is thrown during query execution, it might not be handled properly.

**Check**: Already wrapped in try-catch blocks, but verify error packets are sent before returning.

### 7. checkFreePass Password Comparison
**Issue**: `checkFreePass` (called by `checkNetMarbleClient`) compares plain text password from database with plain text from packet. If passwords are hashed in the database, this will always fail.

**Location**: Line 1303 in `CLLoginHandler.cpp`:
```cpp
if (password==pPacket->getPassword())  // Plain text comparison!
```

**Fix**: This only affects NetMarble clients. Regular clients don't use this path.

### 8. Output Stream Not Flushing
**Issue**: Even though we added `flush()` in `LoginPlayer::sendPacket()`, if an exception occurs after sending the packet but before flushing, the client won't receive it.

**Fix**: Already added flush, but verify it's being called.

### 9. Database Connection Issues
**Issue**: If the database connection fails or times out, queries will throw exceptions.

**Check**: Verify database is accessible and connection pool is working.

### 10. Packet Size or Format Issues
**Issue**: The `LCLoginOK` or `LCLoginError` packet might be malformed or too large.

**Check**: Verify packet sizes and structure match client expectations.

## Debugging Steps

1. **Verify server restarted**: Check that new debug messages appear in logs
2. **Check database password format**: Run the SQL query above to verify password format
3. **Enable verbose logging**: All debug messages should now appear with `[DEBUG]` prefix
4. **Check for exceptions**: Look for any exceptions in logs that aren't being caught
5. **Verify IP checks**: Ensure IP allow/block tables are properly configured
6. **Test with known good credentials**: Use credentials that definitely work
7. **Monitor packet flow**: Check if response packets are actually being sent
8. **Check client logs**: Verify client is receiving and properly handling response packets

