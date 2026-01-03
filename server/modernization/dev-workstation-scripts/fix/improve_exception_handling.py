#!/usr/bin/env python3
"""Improve exception handling in InfoManager load() methods to show actual error messages."""

import re
from pathlib import Path

ITEM_DIR = Path("server/dev-workstation/src/server/gameserver/item")

def improve_exception_handling(file_path):
    """Improve exception handling in a file."""
    with open(file_path, 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
    
    original_content = content
    
    # Find and replace generic exception handler
    pattern = r'} catch \(Error& e\) \{\s*throw;\s*\} catch \(\.\.\.\) \{\s*cerr << "(\w+)::load\(\) : ERROR - Unknown exception occurred" << endl;'
    
    def replace_handler(match):
        class_name = match.group(1)
        return f'}} catch (Error& e) {{\n\t\t\tcerr << "{class_name}::load() : ERROR - " << e.toString() << endl;\n\t\t\tthrow;\n\t\t}} catch (std::exception& e) {{\n\t\t\tcerr << "{class_name}::load() : ERROR - std::exception: " << e.what() << endl;\n\t\t\tm_InfoCount = 0;\n\t\t\tm_pItemInfos = new ItemInfo*[1];\n\t\t\tm_pItemInfos[0] = NULL;\n\t\t}} catch (...) {{\n\t\t\tcerr << "{class_name}::load() : ERROR - Unknown exception occurred" << endl;'
    
    new_content = re.sub(pattern, replace_handler, content, flags=re.MULTILINE)
    
    # Also handle the case where Error is not rethrown
    pattern2 = r'} catch \(Error& e\) \{\s*throw;\s*\} catch \(\.\.\.\) \{\s*cerr << "(\w+)InfoManager::load\(\) : ERROR - Unknown exception occurred" << endl;'
    new_content = re.sub(pattern2, replace_handler, new_content, flags=re.MULTILINE)
    
    if new_content != original_content:
        with open(file_path, 'w', encoding='utf-8', errors='ignore') as f:
            f.write(new_content)
        return True
    
    return False

def main():
    files_updated = 0
    for cpp_file in sorted(ITEM_DIR.glob("*.cpp")):
        if improve_exception_handling(cpp_file):
            files_updated += 1
            print(f"Improved exception handling in {cpp_file.name}")
    
    print(f"\nUpdated {files_updated} files")

if __name__ == '__main__':
    main()

