#!/bin/bash
# Script to apply Connection.cpp and loginserver/main.cpp fixes

cd "$(dirname "$0")"

# Fix Connection.cpp
echo "Applying Connection.cpp fix..."
cd src/server/database
sed -i '/if ( m_bConnected )/,/throw SQLConnectException("Already Connected");/{
	/if ( m_bConnected )/ {
		a\
	{\
		// Check if connection is still alive using mysql_ping\
		// [KR] 연결이 이미 있으면 mysql_ping으로 연결이 살아있는지 확인\
		// [EN] If already connected, check if connection is still alive using mysql_ping\
		if ( mysql_ping(\&m_Mysql) == 0 ) {\
			// Connection is alive, nothing to do\
			// [KR] 연결이 살아있으면 아무것도 하지 않음\
			return;\
		} else {\
			// Connection is dead, close it before reconnecting\
			// [KR] 연결이 죽었으므로 재연결 전에 닫음\
			mysql_close( \&m_Mysql );\
			m_bConnected = false;\
			// Reinitialize MySQL structure\
			if ( mysql_init(\&m_Mysql) == NULL ) {\
				throw Error( mysql_error(\&m_Mysql) );\
			}\
			// Re-set authentication plugin for MySQL 8 (caching_sha2_password)\
			// [KR] MySQL 8 인증 플러그인 재설정 (caching_sha2_password)\
			mysql_options(\&m_Mysql, MYSQL_DEFAULT_AUTH, "caching_sha2_password");\
		}\
	}
	d
	}
	/close();/d
	/throw SQLConnectException/d
}' Connection.cpp

echo "Connection.cpp fix applied (if it didn't work, apply manually)"

# Fix loginserver/main.cpp
echo "Applying loginserver/main.cpp fix..."
cd ../loginserver
sed -i '/g_pLoginServer->start();/a\
		\
		// [KR] start()는 ClientManager::run()에서 무한 루프를 호출하므로 여기서 블록됩니다\
		// [EN] start() will block here as ClientManager::run() has an infinite loop\
		\
		// This code should never be reached if start() blocks properly\
		// [KR] start()가 제대로 블록되면 이 코드는 도달하지 않아야 합니다\
		// [EN] If start() blocks properly, this code should never be reached\
		cerr << "ERROR: LoginServer::start() returned unexpectedly!" << endl;\
		\
		// Fallback: Keep process alive with infinite sleep\
		// [KR] 대체책: 무한 대기로 프로세스 유지\
		while ( true ) {\
			sleep(3600);\
		}' main.cpp

echo "loginserver/main.cpp fix applied (if it didn't work, apply manually)"

echo "Done! Now recompile:"
echo "  cd src/server/database && make clean && make"
echo "  cd ../loginserver && make clean && make"

