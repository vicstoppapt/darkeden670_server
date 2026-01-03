//////////////////////////////////////////////////////////////////////////////
// Filename    : DatabaseManager.h
// Written By  : elca
// Description : 데이터베이스 매니저
//////////////////////////////////////////////////////////////////////////////

#ifndef __DATABASE_MANAGER_H__
#define __DATABASE_MANAGER_H__

#include "Types.h"
#include "Exception.h"
#include <map>
#include "Connection.h"
#include "Mutex.h"

//////////////////////////////////////////////////////////////////////////////
// class DatabaseManager;
//////////////////////////////////////////////////////////////////////////////

class DatabaseManager 
{
public:
	DatabaseManager() throw();
	~DatabaseManager() throw();
	
public:
	void init() throw(Error);
	void addConnection(int TID, Connection * pConnection) throw(DuplicatedException);
	void addDistConnection(int TID, Connection * pConnection) throw(DuplicatedException);
	void addCBillingConnection(int TID, Connection * pConnection) throw(DuplicatedException);
//	void addPCRoomConnection(int TID, Connection * pConnection) throw(DuplicatedException);

	Connection* getConnection(const string& ip) throw(NoSuchElementException);
	Connection* getDistConnection(const string& ip) throw(NoSuchElementException);
	Connection* getCBillingConnection(const string& ip) throw(NoSuchElementException);
//	Connection* getPCRoomConnection(const string& ip) throw(NoSuchElementException);
	Connection* getUserInfoConnection(void) throw() { return m_pUserInfoConnection; }
	void	executeDummyQuery(Connection* pConnection) throw (Error);

	//--------------------------------------------------------------------
	// * elca's NOTE
	// 로그인 서버에서는 클라이언트가 접속할 때마다 해당 클라이언트의 IP를 확인하여
	// DB에 위치한 정보를 확인해야 한다.
	// 각 DB서버별로 DB에 위치한 정보를 저장하는 Table이 필요하다.
	// GameServerIP를 통해 각 클라이언트가 접속할 게임서버의 DB를 다른 서버를
	// 연결하여 확인할 수 있도록 한다.
	//--------------------------------------------------------------------

	//--------------------------------------------------------------------
	// * elca's NOTE
	// 각 서버별로 연결된 Parent/Main DB에 접속한다.
	// 각 DB 서버별로 연결된 서버의 ID가 0 이면 연결하고
	// 각 DB 서버별로 연결된 서버의 ID가 0 이 아닌 숫자로 설정된다.
	// 각 서버별로 연결된 서버의 ID가 0 이면 연결하고 다른 서버를 연결하여 사용할 수
	// 있도록 한다.
	// 또는 각 서버별로 연결된 서버의 ID가 0 이면 연결하고 다른 서버를 연결하여 사용할 수
	// 있도록 한다.
	// 일반 게임서버에서는 연결된 서버의 ID가 0 이면 연결하고 다른 서버를 연결하여 사용할 수
	// 있도록 한다.
	//--------------------------------------------------------------------
	Connection* getConnection( int TID ) throw(NoSuchElementException);
//	void addConnection(WorldID_t WorldID, Connection * pConnection) throw(DuplicatedException);

private:
	// 각 서버별로 연결된 DB 연결
	std::map<int, Connection*> m_Connections;

	// 각 서버별로 연결된 Distribute DB 연결
	std::map<int, Connection*> m_DistConnections;

//	hash_map<WorldID_t, Connection*> m_WorldConnections;
	std::map<int, Connection*> m_WorldConnections;

	// 각 서버별로 연결된 CBilling DB 연결
	std::map<int, Connection*> m_CBillingConnections;

	// PC방 서버에 DB 연결
//	hash_map<int, Connection*> m_PCRoomConnections;

	// 각 서버별로 연결된 DB 연결
	Connection* m_pUserInfoConnection;
	Connection* m_pWorldDefaultConnection;
	Connection* m_pDefaultConnection;
	Connection* m_pDistConnection;

	// mutex
	mutable Mutex m_ConnectionsMutex;
};

// global variable declaration
extern DatabaseManager * g_pDatabaseManager;

#endif
