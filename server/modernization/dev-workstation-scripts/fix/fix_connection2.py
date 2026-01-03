#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import re

# Read Connection.cpp
print("Fixing Connection.cpp...")
with open('src/server/database/Connection.cpp', 'rb') as f:
    content = f.read().decode('utf-8', errors='ignore')

lines = content.split('\n')
new_lines = []
i = 0
destructor_fixed = False
connect_added = False

while i < len(lines):
    # Fix destructor - remove the mysql_ping code and reconnection logic
    if 'Connection::~Connection()' in lines[i] and not destructor_fixed:
        # Keep destructor simple - just close
        new_lines.append(lines[i])
        i += 1
        while i < len(lines) and '__BEGIN_TRY' not in lines[i]:
            new_lines.append(lines[i])
            i += 1
        new_lines.append(lines[i])  # __BEGIN_TRY
        i += 1
        # Skip to the if statement
        while i < len(lines) and 'if ( m_bConnected )' not in lines[i]:
            new_lines.append(lines[i])
            i += 1
        # Add simple close logic
        new_lines.append(lines[i])  # if ( m_bConnected )
        i += 1
        new_lines.append('')
        new_lines.append('	{')
        new_lines.append('		mysql_close( &m_Mysql );')
        new_lines.append('		m_bConnected = false;')
        new_lines.append('	}')
        # Skip old incorrect code
        while i < len(lines) and lines[i].strip() != '}':
            if '__END_CATCH' in lines[i]:
                break
            i += 1
        if i < len(lines) and lines[i].strip() == '}':
            i += 1  # Skip the }
        # Add __END_CATCH
        if '__END_CATCH' in ''.join(lines[i:i+3]):
            while i < len(lines) and '__END_CATCH' not in lines[i]:
                i += 1
            new_lines.append('')
            new_lines.append('	__END_CATCH')
            new_lines.append('')
            new_lines.append('}')
            i += 2
        destructor_fixed = True
        continue
    
    # After close() method, add the two connect() methods
    if 'void Connection::close ()' in lines[i] and not connect_added:
        # Add all lines until after close() method
        while i < len(lines):
            new_lines.append(lines[i])
            if lines[i].strip() == '}' and '__END_CATCH' in ''.join(lines[max(0,i-5):i]):
                i += 1
                break
            i += 1
        
        # Add connect(string, string, string, string, uint) method
        new_lines.append('')
        new_lines.append('')
        new_lines.append('//////////////////////////////////////////////////////////////////////')
        new_lines.append('')
        new_lines.append('//')
        new_lines.append('')
        new_lines.append('//	connect()')
        new_lines.append('')
        new_lines.append('//')
        new_lines.append('')
        new_lines.append('//	 Ÿ̽ õѴ.')
        new_lines.append('')
        new_lines.append('//')
        new_lines.append('')
        new_lines.append('//////////////////////////////////////////////////////////////////////')
        new_lines.append('')
        new_lines.append('')
        new_lines.append('void Connection::connect (string host , string db , string user , string password , uint port )')
        new_lines.append('')
        new_lines.append('	throw ( SQLConnectException )')
        new_lines.append('')
        new_lines.append('{')
        new_lines.append('')
        new_lines.append('	__BEGIN_TRY')
        new_lines.append('')
        new_lines.append('		')
        new_lines.append('')
        new_lines.append('	//  Ϸ ϴµ ̹  Ǿִٸ .')
        new_lines.append('')
        new_lines.append('	if ( m_bConnected ) ')
        new_lines.append('')
        new_lines.append('	{')
        new_lines.append('		// Check if connection is still alive using mysql_ping')
        new_lines.append('		// [KR] 연결이 이미 있으면 mysql_ping으로 연결이 살아있는지 확인')
        new_lines.append('		// [EN] If already connected, check if connection is still alive using mysql_ping')
        new_lines.append('		if ( mysql_ping(&m_Mysql) == 0 ) {')
        new_lines.append('			// Connection is alive, nothing to do')
        new_lines.append('			// [KR] 연결이 살아있으면 아무것도 하지 않음')
        new_lines.append('			return;')
        new_lines.append('		} else {')
        new_lines.append('			// Connection is dead, close it before reconnecting')
        new_lines.append('			// [KR] 연결이 죽었으므로 재연결 전에 닫음')
        new_lines.append('			mysql_close( &m_Mysql );')
        new_lines.append('			m_bConnected = false;')
        new_lines.append('			// Reinitialize MySQL structure')
        new_lines.append('			if ( mysql_init(&m_Mysql) == NULL ) {')
        new_lines.append('				throw Error( mysql_error(&m_Mysql) );')
        new_lines.append('			}')
        new_lines.append('			// Re-set authentication plugin for MySQL 8 (caching_sha2_password)')
        new_lines.append('			// [KR] MySQL 8 인증 플러그인 재설정 (caching_sha2_password)')
        new_lines.append('			mysql_options(&m_Mysql, MYSQL_DEFAULT_AUTH, "caching_sha2_password");')
        new_lines.append('		}')
        new_lines.append('	}')
        new_lines.append('')
        new_lines.append('	m_Host = host;')
        new_lines.append('	m_Database = db;')
        new_lines.append('	m_User = user;')
        new_lines.append('	m_Password = password;')
        new_lines.append('	m_Port = port;')
        new_lines.append('')
        new_lines.append('')
        new_lines.append('')
        new_lines.append('	//--------------------------------------------------')
        new_lines.append('')
        new_lines.append('	//  üũؾ...')
        new_lines.append('')
        new_lines.append('	//--------------------------------------------------')
        new_lines.append('')
        new_lines.append('	m_bConnected = ( mysql_real_connect( &m_Mysql, m_Host.c_str(), m_User.c_str(), m_Password.c_str(), m_Database.c_str(), m_Port , 0, 0 ) != NULL );')
        new_lines.append('')
        new_lines.append('	//cout << "Connection Calls~~~" << endl;')
        new_lines.append('')
        new_lines.append('	')
        new_lines.append('')
        new_lines.append('	// ° ƴ϶ .')
        new_lines.append('')
        new_lines.append('	if( ! m_bConnected ) ')
        new_lines.append('')
        new_lines.append('	{')
        new_lines.append('')
        new_lines.append('		throw SQLConnectException( mysql_error(&m_Mysql) );')
        new_lines.append('')
        new_lines.append('	}')
        new_lines.append('')
        new_lines.append('	')
        new_lines.append('')
        new_lines.append('	__END_CATCH')
        new_lines.append('')
        new_lines.append('}')
        new_lines.append('')
        new_lines.append('')
        new_lines.append('')
        new_lines.append('//////////////////////////////////////////////////////////////////////')
        new_lines.append('')
        new_lines.append('//')
        new_lines.append('')
        new_lines.append('//	connect() - no parameters version')
        new_lines.append('')
        new_lines.append('//')
        new_lines.append('')
        new_lines.append('//	 Ÿ̽ õѴ (stored parameters).')
        new_lines.append('')
        new_lines.append('//')
        new_lines.append('')
        new_lines.append('//////////////////////////////////////////////////////////////////////')
        new_lines.append('')
        new_lines.append('')
        new_lines.append('void Connection::connect ()')
        new_lines.append('')
        new_lines.append('	throw ( SQLConnectException )')
        new_lines.append('')
        new_lines.append('{')
        new_lines.append('')
        new_lines.append('	__BEGIN_TRY')
        new_lines.append('')
        new_lines.append('		')
        new_lines.append('')
        new_lines.append('	//  Ϸ ϴµ ̹  Ǿִٸ .')
        new_lines.append('')
        new_lines.append('	if ( m_bConnected ) ')
        new_lines.append('')
        new_lines.append('	{')
        new_lines.append('		// Check if connection is still alive using mysql_ping')
        new_lines.append('		// [KR] 연결이 이미 있으면 mysql_ping으로 연결이 살아있는지 확인')
        new_lines.append('		// [EN] If already connected, check if connection is still alive using mysql_ping')
        new_lines.append('		if ( mysql_ping(&m_Mysql) == 0 ) {')
        new_lines.append('			// Connection is alive, nothing to do')
        new_lines.append('			// [KR] 연결이 살아있으면 아무것도 하지 않음')
        new_lines.append('			return;')
        new_lines.append('		} else {')
        new_lines.append('			// Connection is dead, close it before reconnecting')
        new_lines.append('			// [KR] 연결이 죽었으므로 재연결 전에 닫음')
        new_lines.append('			mysql_close( &m_Mysql );')
        new_lines.append('			m_bConnected = false;')
        new_lines.append('			// Reinitialize MySQL structure')
        new_lines.append('			if ( mysql_init(&m_Mysql) == NULL ) {')
        new_lines.append('				throw Error( mysql_error(&m_Mysql) );')
        new_lines.append('			}')
        new_lines.append('			// Re-set authentication plugin for MySQL 8 (caching_sha2_password)')
        new_lines.append('			// [KR] MySQL 8 인증 플러그인 재설정 (caching_sha2_password)')
        new_lines.append('			mysql_options(&m_Mysql, MYSQL_DEFAULT_AUTH, "caching_sha2_password");')
        new_lines.append('		}')
        new_lines.append('	}')
        new_lines.append('')
        new_lines.append('')
        new_lines.append('')
        new_lines.append('	//--------------------------------------------------')
        new_lines.append('')
        new_lines.append('	//  üũؾ...')
        new_lines.append('')
        new_lines.append('	//--------------------------------------------------')
        new_lines.append('')
        new_lines.append('	m_bConnected = ( mysql_real_connect( &m_Mysql, m_Host.c_str(), m_User.c_str(), m_Password.c_str(), m_Database.c_str(), m_Port , 0, 0 ) != NULL );')
        new_lines.append('')
        new_lines.append('	//cout << "Connection Calls~~~" << endl;')
        new_lines.append('')
        new_lines.append('	')
        new_lines.append('')
        new_lines.append('	// ° ƴ϶ .')
        new_lines.append('')
        new_lines.append('	if( ! m_bConnected ) ')
        new_lines.append('')
        new_lines.append('	{')
        new_lines.append('')
        new_lines.append('		throw SQLConnectException( mysql_error(&m_Mysql) );')
        new_lines.append('')
        new_lines.append('	}')
        new_lines.append('')
        new_lines.append('	')
        new_lines.append('')
        new_lines.append('	__END_CATCH')
        new_lines.append('')
        new_lines.append('}')
        connect_added = True
        continue
    
    new_lines.append(lines[i])
    i += 1

# Write back
new_content = '\n'.join(new_lines)
with open('src/server/database/Connection.cpp', 'wb') as f:
    f.write(new_content.encode('utf-8'))

print("✓ Connection.cpp fixed")

