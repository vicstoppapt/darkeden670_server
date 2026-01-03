#!/usr/bin/env python3
"""
Fix SQL queries in InfoManager load() methods.
Replaces "SELECT MAX(ItemType) FROM ...Info" with proper SELECT queries
by analyzing the setter calls in the code.
"""

import re
import os
import sys
from pathlib import Path

# Base directory for item files
ITEM_DIR = Path("server/dev-workstation/src/server/gameserver/item")

# Column mappings based on setter names
COLUMN_MAP = {
    'setItemType': 'ItemType',
    'setName': 'Name',
    'setEName': 'EName',
    'setPrice': 'Price',
    'setVolumeType': 'VolumeType',
    'setVolume': 'Volume',  # Some use Volume instead of VolumeType
    'setWeight': 'Weight',
    'setRatio': 'Ratio',
    'setDurability': 'Durability',
    'setDefenseBonus': 'Defense',
    'setProtectionBonus': 'Protection',
    'setMagicProtection': 'MagicProtection',
    'setReqAbility': 'ReqAbility',
    'setItemLevel': 'ItemLevel',
    'setDefaultOptions': 'DefaultOption',
    'setDefaultOption': 'DefaultOption',
    'setUpgradeRatio': 'UpgradeRatio',
    'setUpgradeCrashPercent': 'UpgradeCrashPercent',
    'setNextOptionRatio': 'NextOptionRatio',
    'setNextItemType': 'NextItemType',
    'setDowngradeRatio': 'DowngradeRatio',
    'setCallNPCID': 'CallNPCID',
    'setScriptType': 'ScriptType',
    'setOptionClass': 'OptionClass',
    'setSetOptionType': 'SetOptionType',
    'setRace': 'Race',
    'setRelicType': 'RelicType',
}

def extract_columns_from_code(file_path):
    """Extract column list by analyzing setter calls in the load() method."""
    with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    # Find the section after "Querying all ...Info records"
    # Look for the while loop that processes results
    pattern = r'Querying all (\w+)Info records.*?executeQuery\("SELECT MAX\(ItemType\) FROM'
    match = re.search(pattern, content, re.DOTALL)
    
    if not match:
        return None
    
    table_name = match.group(1)
    
    # Find the setter calls after the query
    # Look for pattern: pResult->getInt/getString followed by setter calls
    setter_pattern = r'pResult->(?:getInt|getString|getDWORD|getBYTE)\([^)]+\)'
    
    # Find all setter calls in the processing loop
    setter_calls = []
    lines = content.split('\n')
    
    in_processing_loop = False
    brace_count = 0
    
    for i, line in enumerate(lines):
        if 'Querying all' in line and 'Info records' in line:
            in_processing_loop = False
        if 'executeQuery("SELECT MAX(ItemType)' in line:
            in_processing_loop = True
            brace_count = 0
        
        if in_processing_loop:
            # Count braces to track when we exit the while loop
            brace_count += line.count('{') - line.count('}')
            
            # Look for setter calls
            for setter_name, column_name in COLUMN_MAP.items():
                if setter_name in line and ('pResult->get' in line or '++i' in line):
                    if setter_name not in [s[0] for s in setter_calls]:
                        setter_calls.append((setter_name, column_name))
            
            # Exit loop when we close the while block
            if brace_count < 0 and '}' in line:
                break
    
    # If we found setters, build column list
    if setter_calls:
        columns = [col for _, col in setter_calls]
        return columns, table_name
    
    return None

def find_table_name_from_query(file_path):
    """Find the table name from the SELECT MAX query."""
    with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    # Look for: SELECT MAX(ItemType) FROM TableNameInfo
    pattern = r'executeQuery\("SELECT MAX\(ItemType\) FROM (\w+)"\)'
    match = re.search(pattern, content)
    
    if match:
        return match.group(1)
    
    return None

def analyze_setters_from_file(file_path):
    """Analyze a file to determine what columns it needs."""
    with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    # Find the section with setter calls after the SELECT MAX query
    # This is between "executeQuery("SELECT MAX(ItemType) FROM" and the end of the while loop
    
    # Split content into lines for easier analysis
    lines = content.split('\n')
    
    # Find the line with "SELECT MAX(ItemType)"
    start_idx = None
    for i, line in enumerate(lines):
        if 'executeQuery("SELECT MAX(ItemType)' in line:
            start_idx = i
            break
    
    if start_idx is None:
        return None, None
    
    # Find the table name
    table_match = re.search(r'FROM (\w+)"\)', lines[start_idx])
    if not table_match:
        return None, None
    
    table_name = table_match.group(1)
    
    # Find all setter calls in the next 50 lines (should be enough for the processing loop)
    columns = []
    seen_setters = set()
    
    for i in range(start_idx, min(start_idx + 100, len(lines))):
        line = lines[i]
        
        # Look for setter patterns like: pInfo->setXXX(pResult->getXXX(++i))
        for setter_method, column_name in COLUMN_MAP.items():
            if setter_method in line and ('pResult->get' in line or '++i' in line or 'getInt' in line or 'getString' in line):
                if setter_method not in seen_setters:
                    seen_setters.add(setter_method)
                    columns.append(column_name)
    
    # If no columns found, try a simpler pattern
    if not columns:
        # Look for common patterns in the database
        # Most items start with: ItemType, Name, EName, Price, VolumeType/Volume, Weight, Ratio
        if 'setVolumeType' in content:
            columns = ['ItemType', 'Name', 'EName', 'Price', 'VolumeType', 'Weight', 'Ratio']
        elif 'setVolume' in content:
            columns = ['ItemType', 'Name', 'EName', 'Price', 'Volume', 'Weight', 'Ratio']
        else:
            columns = ['ItemType', 'Name', 'EName', 'Price', 'Volume', 'Weight', 'Ratio']
        
        # Add additional columns based on what setters are present
        if 'setDurability' in content:
            columns.append('Durability')
        if 'setDefenseBonus' in content:
            columns.append('Defense')
        if 'setProtectionBonus' in content:
            columns.append('Protection')
        if 'setMagicProtection' in content:
            columns.append('MagicProtection')
        if 'setReqAbility' in content:
            columns.append('ReqAbility')
        if 'setItemLevel' in content:
            columns.append('ItemLevel')
        if 'setDefaultOptions' in content or 'setDefaultOption' in content:
            columns.append('DefaultOption')
        if 'setUpgradeRatio' in content:
            columns.append('UpgradeRatio')
        if 'setUpgradeCrashPercent' in content:
            columns.append('UpgradeCrashPercent')
        if 'setNextOptionRatio' in content:
            columns.append('NextOptionRatio')
        if 'setNextItemType' in content:
            columns.append('NextItemType')
        if 'setDowngradeRatio' in content:
            columns.append('DowngradeRatio')
        if 'setCallNPCID' in content:
            columns.append('CallNPCID')
        if 'setScriptType' in content:
            columns.append('ScriptType')
        if 'setOptionClass' in content:
            columns.append('OptionClass')
        if 'setSetOptionType' in content:
            columns.append('SetOptionType')
        if 'setRace' in content:
            columns.append('Race')
        if 'setRelicType' in content:
            columns.append('RelicType')
    
    return columns, table_name

def fix_file(file_path):
    """Fix the SQL query in a single file."""
    columns, table_name = analyze_setters_from_file(file_path)
    
    if not columns or not table_name:
        print(f"  [SKIP] Could not determine columns for {file_path.name}")
        return False
    
    with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    # Find and replace the incorrect query
    # Pattern: pResult = pStmt->executeQuery("SELECT MAX(ItemType) FROM TableName");
    old_pattern = r'pResult\s*=\s*pStmt->executeQuery\("SELECT MAX\(ItemType\) FROM ' + re.escape(table_name) + r'"\)'
    new_query = 'pResult = pStmt->executeQuery("SELECT ' + ', '.join(columns) + ' FROM ' + table_name + '")'
    
    # Try different patterns
    patterns_to_try = [
        (r'pResult\s*=\s*pStmt->executeQuery\("SELECT MAX\(ItemType\) FROM ' + re.escape(table_name) + r'"\)',
         'pResult = pStmt->executeQuery("SELECT ' + ', '.join(columns) + ' FROM ' + table_name + '")'),
        (r'executeQuery\("SELECT MAX\(ItemType\) FROM ' + re.escape(table_name) + r'"\)',
         'executeQuery("SELECT ' + ', '.join(columns) + ' FROM ' + table_name + '")'),
        (r'"SELECT MAX\(ItemType\) FROM ' + re.escape(table_name) + r'"',
         '"SELECT ' + ', '.join(columns) + ' FROM ' + table_name + '"'),
    ]
    
    new_content = content
    found = False
    
    for old_pat, new_q in patterns_to_try:
        if re.search(old_pat, content):
            new_content = re.sub(old_pat, new_q, content)
            found = True
            break
    
    if not found:
        print(f"  [SKIP] Could not find query pattern in {file_path.name}")
        return False
    
    if new_content != content:
        with open(file_path, 'w', encoding='utf-8', errors='ignore') as f:
            f.write(new_content)
        print(f"  [FIXED] {file_path.name} - Columns: {', '.join(columns)}")
        return True
    
    return False

def main():
    """Main function to fix all files."""
    if not ITEM_DIR.exists():
        print(f"Error: Directory {ITEM_DIR} does not exist")
        sys.exit(1)
    
    print("Scanning for files with incorrect SQL queries...")
    
    # Find all .cpp files with the incorrect query pattern
    files_to_fix = []
    for cpp_file in ITEM_DIR.glob("*.cpp"):
        with open(cpp_file, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()
            if 'executeQuery("SELECT MAX(ItemType)' in content:
                files_to_fix.append(cpp_file)
    
    print(f"Found {len(files_to_fix)} files with incorrect queries\n")
    
    fixed_count = 0
    for file_path in sorted(files_to_fix):
        if fix_file(file_path):
            fixed_count += 1
    
    print(f"\nFixed {fixed_count} out of {len(files_to_fix)} files")

if __name__ == '__main__':
    main()

