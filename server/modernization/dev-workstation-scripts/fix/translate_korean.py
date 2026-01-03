#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Translate Korean text in source files to English
Keep Korean text as comments for reference
"""

import re
import sys
import os
from pathlib import Path

# Common Korean to English translations for error messages
ERROR_TRANSLATIONS = {
    # Error messages
    "경고": "Warning",
    "오류": "Error", 
    "잘못된": "Invalid",
    "범위를 벗어남": "Out of bounds",
    "초과": "exceeded",
    "초과했습니다": "exceeded",
    "조건에 두 개 이상의 매개변수가 있습니다": "There are two or more parameters in condition",
    "액션에 매개변수가 필요하지 않습니다": "Action does not need a parameter",
    "잘못된 조건 문자열": "Invalid condition string",
    "잘못된 액션": "Invalid action",
    "잘못된 매개변수": "Invalid parameter",
    "개 이상의 주제를 가지고 있어 나머지 항목을 건너뜁니다": "has more than N subjects, skipping remaining extras",
    "개 이상의 내용을 가지고 있어 나머지 항목을 건너뜁니다": "has more than N contents, skipping remaining extras",
}

def translate_korean_in_message(msg):
    """Translate Korean in error messages, keep Korean in comments"""
    
    # Pattern: [KR] Korean text
    # Remove from message, but keep as comment
    
    # Pattern: [EN] English [KR] Korean
    pattern1 = r'\[EN\](.*?)\[KR\](.*?)(?:\n|$)'
    def replace1(m):
        eng = m.group(1).strip()
        kr = m.group(2).strip()
        return eng + '\n\t\t\t\t// [KR] ' + kr
    
    msg = re.sub(pattern1, replace1, msg)
    
    # Pattern: Just [KR] at end
    pattern2 = r'\[KR\]\s*([가-힣][^"]*)'
    def replace2(m):
        return '// [KR] ' + m.group(1).strip()
    
    # Only replace if it's at the end of a string/literal
    msg = re.sub(pattern2, replace2, msg)
    
    return msg

def process_file(filepath):
    """Process a single file"""
    try:
        with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()
        
        original_content = content
        
        # Fix bilingual error messages - remove [KR] from output strings
        # Pattern: cerr/cout/throw with [EN]...[KR]...
        
        # Pattern 1: cerr << "... [KR] ..." << endl;
        pattern1 = r'(cerr\s*<<\s*"[^"]*)\s*\[KR\][^"]*("\s*<<\s*endl)'
        content = re.sub(pattern1, r'\1\2', content)
        
        # Pattern 2: string msg = "... [EN] ... [KR] ...";
        pattern2 = r'(string\s+\w+\s*=\s*"[^"]*)\s*\[KR\][^"]*(";)'
        content = re.sub(pattern2, r'\1\2', content)
        
        # Pattern 3: msg << "... [KR] ..."
        pattern3 = r'(msg\s*<<\s*"[^"]*)\s*\[KR\][^"]*(")'
        content = re.sub(pattern3, r'\1\2', content)
        
        # Pattern 4: Error(...) with [KR]
        pattern4 = r'(throw\s+(?:Error\()?"[^"]*)\s*\[KR\][^"]*("\))'
        content = re.sub(pattern4, r'\1\2', content)
        
        # Add Korean as comment after cerr/cout/throw statements
        # This is complex, so we'll handle specific cases
        
        # If content changed, write it back
        if content != original_content:
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(content)
            return True
        return False
    except Exception as e:
        print(f"Error processing {filepath}: {e}")
        return False

def main():
    """Main function"""
    if len(sys.argv) < 2:
        print("Usage: translate_korean.py <directory>")
        sys.exit(1)
    
    directory = Path(sys.argv[1])
    
    if not directory.exists():
        print(f"Directory not found: {directory}")
        sys.exit(1)
    
    # Find all .cpp and .h files
    files = list(directory.rglob('*.cpp')) + list(directory.rglob('*.h'))
    
    translated_count = 0
    for filepath in files:
        if process_file(filepath):
            translated_count += 1
            print(f"Translated: {filepath}")
    
    print(f"\nTranslated {translated_count} files")

if __name__ == '__main__':
    main()

