#!/usr/bin/env python3
"""
Fix MySQL 4 date defaults for MySQL 8 compatibility
"""
import re
import sys

if len(sys.argv) < 2:
    print("Usage: fix_sql_dates.py <sql_file>")
    sys.exit(1)

sql_file = sys.argv[1]

print(f"Fixing date defaults in: {sql_file}")

with open(sql_file, 'r', encoding='latin-1', errors='ignore') as f:
    content = f.read()

# Fix DEFAULT 'NULL' to DEFAULT NULL
content = re.sub(r"DEFAULT 'NULL'", "DEFAULT NULL", content)
# Fix DEFAULT 'NULL 00:00:00' (from datetime replacements)
content = re.sub(r"DEFAULT 'NULL 00:00:00'", "DEFAULT NULL", content)
content = re.sub(r"DEFAULT 'NULL 00:00:00'", "DEFAULT NULL", content)

# Fix all date/datetime/timestamp fields with NULL defaults
# Pattern: any date type, optionally NOT NULL, DEFAULT NULL or DEFAULT 'NULL'
patterns = [
    (r"(\w+date|\w+Date)\s+NOT\s+NULL\s+DEFAULT\s+NULL", r"\1 DEFAULT NULL"),
    (r"(\w+date|\w+Date)\s+NOT\s+NULL\s+DEFAULT\s+'NULL'", r"\1 DEFAULT NULL"),
    (r"(\w+date|\w+Date)\s+DEFAULT\s+'NULL'", r"\1 DEFAULT NULL"),
    (r"datetime\s+NOT\s+NULL\s+DEFAULT\s+NULL", "datetime DEFAULT NULL"),
    (r"datetime\s+NOT\s+NULL\s+DEFAULT\s+'NULL'", "datetime DEFAULT NULL"),
    (r"datetime\s+DEFAULT\s+'NULL'", "datetime DEFAULT NULL"),
    (r"timestamp\s+NOT\s+NULL\s+DEFAULT\s+NULL", "timestamp DEFAULT NULL"),
    (r"timestamp\s+NOT\s+NULL\s+DEFAULT\s+'NULL'", "timestamp DEFAULT NULL"),
    (r"timestamp\s+DEFAULT\s+'NULL'", "timestamp DEFAULT NULL"),
    (r"date\s+NOT\s+NULL\s+DEFAULT\s+NULL", "date DEFAULT NULL"),
    (r"date\s+NOT\s+NULL\s+DEFAULT\s+'NULL'", "date DEFAULT NULL"),
    (r"date\s+DEFAULT\s+'NULL'", "date DEFAULT NULL"),
]

for pattern, replacement in patterns:
    content = re.sub(pattern, replacement, content, flags=re.IGNORECASE)

with open(sql_file, 'w', encoding='utf-8') as f:
    f.write(content)

print("✓ Fixed date defaults")

