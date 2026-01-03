#!/usr/bin/env python3
"""
Bulk fix script for InfoManager::load() methods
Applies COALESCE, error handling, and NULL-safe string handling
"""

import re
import os
import sys

def fix_infomanager_load(filepath):
    """Fix a single InfoManager::load() method"""
    try:
        with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()
        
        original = content
        
        # Check if already fixed
        if 'COALESCE(MAX(ItemType)' in content and 'try {' in content:
            return False, "Already fixed"
        
        # Find the load() method
        load_match = re.search(r'(void\s+\w+InfoManager::load\(\)[^{]+{.*?__BEGIN_TRY.*?)(Statement.*?)(__END_CATCH.*?})', content, re.DOTALL)
        if not load_match:
            return False, "Could not find load() method pattern"
        
        prefix = load_match.group(1)
        method_body = load_match.group(2)
        suffix = load_match.group(3)
        
        # Get table name from SELECT MAX query
        table_match = re.search(r'SELECT\s+(?:ifnull\(|COALESCE\()?MAX\(ItemType\)[^F]*FROM\s+(\w+Info)', method_body, re.IGNORECASE)
        if not table_match:
            return False, "Could not find table name"
        
        table_name = table_match.group(1)
        manager_name = os.path.basename(filepath).replace('.cpp', '').replace('Item', 'ItemInfoManager')
        
        # Check for ReqAbility and DefaultOptions
        has_req_ability = 'ReqAbility' in method_body
        has_default_options = 'DefaultOptions' in method_body or 'DefaultOption' in method_body
        
        # Build the fixed method
        fixed_body = f'''	cerr << "[DEBUG] {manager_name}::load() - Entry" << endl; fflush(stderr);

	Statement* pStmt = NULL;
	Result* pResult = NULL;

	try {{
		BEGIN_DB 
		{{
			pStmt = g_pDatabaseManager->getConnection("DARKEDEN")->createStatement();

			cerr << "[DEBUG] {manager_name}::load() - Querying MAX(ItemType)" << endl; fflush(stderr);
			pResult = pStmt->executeQuery("SELECT COALESCE(MAX(ItemType), 0) FROM {table_name}");

			if (pResult->getRowCount() == 0)
			{{
				cerr << "[DEBUG] {manager_name}::load() - Empty result set, setting count to 0" << endl; fflush(stderr);
				m_InfoCount = 0;
			}}
			else
			{{
				cerr << "[DEBUG] {manager_name}::load() - Getting next row" << endl; fflush(stderr);
				pResult->next();
				m_InfoCount = pResult->getInt(1);
				cerr << "[DEBUG] {manager_name}::load() - InfoCount: " << m_InfoCount << endl; fflush(stderr);
			}}

			cerr << "[DEBUG] {manager_name}::load() - Allocating ItemInfo array, size: " << (m_InfoCount+1) << endl; fflush(stderr);
			m_pItemInfos = new ItemInfo*[m_InfoCount+1];

			for (uint i = 0 ; i <= m_InfoCount ; i ++)
				m_pItemInfos[i] = NULL;
			cerr << "[DEBUG] {manager_name}::load() - Array allocated and initialized" << endl; fflush(stderr);

			cerr << "[DEBUG] {manager_name}::load() - Querying all {table_name} records" << endl; fflush(stderr);
'''
        
        # Extract the SELECT query
        select_match = re.search(r'(pResult\s*=\s*pStmt->executeQuery\s*\([^;]+;)', method_body, re.DOTALL | re.IGNORECASE)
        if select_match:
            fixed_body += '			' + select_match.group(1).replace('\n', '\n			') + '\n'
            fixed_body += f'			cerr << "[DEBUG] {manager_name}::load() - Query executed, row count: " << pResult->getRowCount() << endl; fflush(stderr);\n\n'
        
        # Extract the while loop
        while_match = re.search(r'(while\s*\(pResult->next\(\)\s*\)\s*\{.*?addItemInfo.*?\})', method_body, re.DOTALL)
        if while_match:
            loop_body = while_match.group(1)
            
            # Add row counter
            loop_body = re.sub(r'(while\s*\(pResult->next\(\)\s*\))', 
                              r'uint rowNum = 0;\n\t\t\twhile (pResult->next())', loop_body)
            loop_body = re.sub(r'(while\s*\(pResult->next\(\)\s*\)\s*\{)', 
                              r'\1\n\t\t\t\trowNum++;\n\t\t\t\tcerr << "[DEBUG] ' + manager_name + '::load() - Processing row " << rowNum << endl; fflush(stderr);', loop_body)
            
            # Fix ReqAbility if present
            if has_req_ability:
                loop_body = re.sub(
                    r'(setReqAbility\s*\(pResult->getString\([^)]+\)\s*\))',
                    r'''const char* reqAbilityStr = pResult->getString(\1);\n\t\t\t\tif (reqAbilityStr != NULL) {\n\t\t\t\t\tstring reqAbility = reqAbilityStr;\n\t\t\t\t\tpInfo->setReqAbility(reqAbility);\n\t\t\t\t} else {\n\t\t\t\t\tpInfo->setReqAbility("");\n\t\t\t\t}''',
                    loop_body
                )
            
            # Fix DefaultOptions if present
            if has_default_options:
                loop_body = re.sub(
                    r'(setDefaultOptions?\s*\(pResult->getString\([^)]+\)\s*\))',
                    r'''const char* defaultOptStr = pResult->getString(\1);\n\t\t\t\tif (defaultOptStr != NULL) {\n\t\t\t\t\tpInfo->setDefaultOptions(defaultOptStr);\n\t\t\t\t} else {\n\t\t\t\t\tpInfo->setDefaultOptions("");\n\t\t\t\t}''',
                    loop_body
                )
            
            # Add logging after addItemInfo
            loop_body = re.sub(r'(addItemInfo\([^)]+\);)\s*}', 
                              r'\1\n\t\t\t\tcerr << "[DEBUG] ' + manager_name + '::load() - Row " << rowNum << " - addItemInfo completed" << endl; fflush(stderr);\n\t\t\t}', loop_body)
            
            fixed_body += '\t\t\t' + loop_body.replace('\n', '\n\t\t\t') + '\n'
        
        fixed_body += f'''			
			cerr << "[DEBUG] {manager_name}::load() - Finished loading " << rowNum << " records" << endl; fflush(stderr);
			SAFE_DELETE(pStmt);
		}}
		END_DB(pStmt)
	}} catch (const char* msg) {{
		cerr << "{manager_name}::load() : WARNING - " << (msg ? msg : "Unknown SQL error") << endl;
		cerr << "{manager_name}::load() : The {table_name} table is missing from the database!" << endl;
		cerr << "{manager_name}::load() : Continuing with empty manager (m_InfoCount=0)" << endl;
		
		m_InfoCount = 0;
		m_pItemInfos = new ItemInfo*[1];
		m_pItemInfos[0] = NULL;
	}} catch (Error& e) {{
		throw;
	}} catch (...) {{
		cerr << "{manager_name}::load() : ERROR - Unknown exception occurred" << endl;
		m_InfoCount = 0;
		m_pItemInfos = new ItemInfo*[1];
		m_pItemInfos[0] = NULL;
	}}
	
	cerr << "[DEBUG] {manager_name}::load() - Exit, m_InfoCount=" << m_InfoCount << endl; fflush(stderr);'''
        
        # Replace in original content
        new_content = content.replace(load_match.group(0), prefix + fixed_body + suffix)
        
        if new_content != original:
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(new_content)
            return True, "Fixed"
        else:
            return False, "No changes made"
            
    except Exception as e:
        return False, f"Error: {str(e)}"

if __name__ == '__main__':
    base_path = "server/dev-workstation/src/server/gameserver/item"
    
    if len(sys.argv) >= 2:
        # Process specific files
        for filepath in sys.argv[1:]:
            if os.path.exists(filepath):
                success, msg = fix_infomanager_load(filepath)
                status = "✓" if success else "✗"
                print(f"{status} {os.path.basename(filepath)}: {msg}")
            else:
                print(f"✗ {filepath}: File not found")
    else:
        # Process all .cpp files in item directory
        already_fixed = [
            "Sword.cpp", "Trouser.cpp", "Serum.cpp", "VampireETC.cpp", "SlayerPortalItem.cpp", 
            "VampirePortalItem.cpp", "EventGiftBox.cpp", "EventStar.cpp", "VampireEarring.cpp", 
            "Relic.cpp", "VampireWeapon.cpp", "VampireAmulet.cpp", "QuestItem.cpp", "EventETC.cpp", 
            "EventTree.cpp", "EventItem.cpp", "CoupleRing.cpp", "DyePotion.cpp", "ResurrectItem.cpp", 
            "MixingItem.cpp", "AR.cpp", "Belt.cpp", "Blade.cpp", "BloodBible.cpp", "Bomb.cpp",
            "Bracelet.cpp", "CastleSymbol.cpp", "Coat.cpp", "Cross.cpp"
        ]
        
        all_files = sorted([f for f in os.listdir(base_path) if f.endswith('.cpp') and f not in already_fixed])
        print(f"Processing {len(all_files)} files...\n")
        
        for filename in all_files:
            filepath = os.path.join(base_path, filename)
            if os.path.exists(filepath):
                success, msg = fix_infomanager_load(filepath)
                status = "✓" if success else "✗"
                print(f"{status} {filename}: {msg}")
            else:
                print(f"✗ {filename}: File not found")

