# Manual Fixes Needed - Connection.cpp and loginserver/main.cpp

## Status Summary

✅ **COMPLETED:**
- Statement.cpp - MySQL connection health check (COMPILED AND WORKING)
- sharedserver/main.cpp - Process blocking (COMPILED AND WORKING)

⚠️ **NEEDS MANUAL FIX:**
- Connection.cpp - Reconnection logic (encoding issues prevented auto-edit)
- loginserver/main.cpp - Process blocking (encoding issues prevented auto-edit)

## Manual Fix #1: Connection.cpp

**File:** `src/server/database/Connection.cpp`

**Location:** Around line 280-292

**Current Code:**
```cpp
	if ( m_bConnected ) 

	{

		// ̷ ,  ݾְ ܸ  ̴.

		close();



		throw SQLConnectException("Already Connected"); 

	}
```

**Replace With:**
```cpp
	if ( m_bConnected ) 

	{
		// Check if connection is still alive using mysql_ping
		// [KR] 연결이 이미 있으면 mysql_ping으로 연결이 살아있는지 확인
		// [EN] If already connected, check if connection is still alive using mysql_ping
		if ( mysql_ping(&m_Mysql) == 0 ) {
			// Connection is alive, nothing to do
			// [KR] 연결이 살아있으면 아무것도 하지 않음
			return;
		} else {
			// Connection is dead, close it before reconnecting
			// [KR] 연결이 죽었으므로 재연결 전에 닫음
			mysql_close( &m_Mysql );
			m_bConnected = false;
			// Reinitialize MySQL structure
			if ( mysql_init(&m_Mysql) == NULL ) {
				throw Error( mysql_error(&m_Mysql) );
			}
			// Re-set authentication plugin for MySQL 8 (caching_sha2_password)
			// [KR] MySQL 8 인증 플러그인 재설정 (caching_sha2_password)
			mysql_options(&m_Mysql, MYSQL_DEFAULT_AUTH, "caching_sha2_password");
		}
	}
```

## Manual Fix #2: loginserver/main.cpp

**File:** `src/server/loginserver/main.cpp`

**Location:** Around line 136, after `g_pLoginServer->start();`

**Current Code:**
```cpp
		g_pLoginServer->start();
	}
```

**Replace With:**
```cpp
		// [KR] start()는 ClientManager::run()에서 무한 루프를 호출하므로 여기서 블록됩니다
		// [EN] start() will block here as ClientManager::run() has an infinite loop
		g_pLoginServer->start();
		
		// This code should never be reached if start() blocks properly
		// [KR] start()가 제대로 블록되면 이 코드는 도달하지 않아야 합니다
		// [EN] If start() blocks properly, this code should never be reached
		cerr << "ERROR: LoginServer::start() returned unexpectedly!" << endl;
		
		// Fallback: Keep process alive with infinite sleep
		// [KR] 대체책: 무한 대기로 프로세스 유지
		while ( true ) {
			sleep(3600);
		}
	}
```

**Also add include at top:**
```cpp
#include <unistd.h>
```

## After Manual Fixes

1. Recompile database libraries:
   ```bash
   cd src/server/database
   make clean && make
   ```

2. Recompile loginserver:
   ```bash
   cd src/server/loginserver
   make clean && make
   ```

3. Test servers:
   ```bash
   cd bin
   ./loginserver -f ../conf/loginserver.conf > ../log/loginserver.log 2>&1 &
   ./sharedserver -f ../conf/sharedserver.conf > ../log/sharedserver.log 2>&1 &
   ```

4. Check status:
   ```bash
   ./check_server_status.sh
   ```

## Why These Fixes Are Critical

**Connection.cpp fix:**
- Allows `Statement::executeQuery()` reconnection to work properly
- Without this, the Statement-level ping check can't reconnect (throws "Already Connected")
- This is why servers still crash with "Server shutdown in progress" errors

**loginserver/main.cpp fix:**
- Ensures loginserver process stays alive even if `start()` returns unexpectedly
- Provides fallback safety mechanism
- Matches the fix already applied to sharedserver

## Current Status

- Statement.cpp fix is working and will catch dead connections
- BUT Connection.cpp fix is needed to allow reconnection to succeed
- Once both fixes are applied, servers should stay running without MySQL connection errors

