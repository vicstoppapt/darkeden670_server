#!/usr/bin/env python3
"""
Fix code to remove zones 1205 and 1206 references
Replace with zone 72 (Ousters starting zone)
"""

import re
import sys
import os
from datetime import datetime

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
HERO_ITEM_FILE = os.path.join(PROJECT_ROOT, "src/server/gameserver/HeroItemManager.cpp")
DRAGON_EYE_FILE = os.path.join(PROJECT_ROOT, "src/server/gameserver/war/DragonEyeManager.cpp")

def fix_hero_item_manager():
    """Fix HeroItemManager.cpp"""
    print(f"Fixing {HERO_ITEM_FILE}...")
    
    # Read file
    with open(HERO_ITEM_FILE, 'rb') as f:
        content = f.read()
    
    # Backup
    backup_file = f"{HERO_ITEM_FILE}.backup_{datetime.now().strftime('%Y%m%d_%H%M%S')}"
    with open(backup_file, 'wb') as f:
        f.write(content)
    print(f"  Backup created: {backup_file}")
    
    # Replace zone 1205 with 72
    content = re.sub(
        rb'm_OustersDefaultPositions\[4\]\.set\(\s*1205,',
        b'm_OustersDefaultPositions[4].set(   72,',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[5\]\.set\(\s*1205,',
        b'm_OustersDefaultPositions[5].set(   72,',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[6\]\.set\(\s*1205,',
        b'm_OustersDefaultPositions[6].set(   72,',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[7\]\.set\(\s*1205,',
        b'm_OustersDefaultPositions[7].set(   72,',
        content
    )
    
    # Replace zone 1206 with 72
    content = re.sub(
        rb'm_OustersDefaultPositions\[8\]\.set\(\s*1206,',
        b'm_OustersDefaultPositions[8].set(   72,',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[9\]\.set\(\s*1206,',
        b'm_OustersDefaultPositions[9].set(   72,',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[10\]\.set\(\s*1206,',
        b'm_OustersDefaultPositions[10].set(   72,',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[11\]\.set\(\s*1206,',
        b'm_OustersDefaultPositions[11].set(   72,',
        content
    )
    
    # Update coordinates to use zone 72 coordinates
    content = re.sub(
        rb'm_OustersDefaultPositions\[4\]\.set\(\s*72,\s*60,\s*69',
        b'm_OustersDefaultPositions[4].set(   72,  69, 162',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[5\]\.set\(\s*72,\s*62,\s*66',
        b'm_OustersDefaultPositions[5].set(   72,  70, 162',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[6\]\.set\(\s*72,\s*62,\s*71',
        b'm_OustersDefaultPositions[6].set(   72,  71, 162',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[7\]\.set\(\s*72,\s*64,\s*69',
        b'm_OustersDefaultPositions[7].set(   72,  72, 162',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[8\]\.set\(\s*72,\s*82,\s*54',
        b'm_OustersDefaultPositions[8].set(   72,  73, 162',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[9\]\.set\(\s*72,\s*82,\s*55',
        b'm_OustersDefaultPositions[9].set(   72,  74, 162',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[10\]\.set\(\s*72,\s*80,\s*52',
        b'm_OustersDefaultPositions[10].set(   72,  75, 162',
        content
    )
    content = re.sub(
        rb'm_OustersDefaultPositions\[11\]\.set\(\s*72,\s*84,\s*52',
        b'm_OustersDefaultPositions[11].set(   72,  76, 162',
        content
    )
    
    # Write back
    with open(HERO_ITEM_FILE, 'wb') as f:
        f.write(content)
    
    print(f"  ✓ Fixed HeroItemManager.cpp")

def fix_dragon_eye_manager():
    """Fix DragonEyeManager.cpp"""
    print(f"Fixing {DRAGON_EYE_FILE}...")
    
    # Read file
    with open(DRAGON_EYE_FILE, 'rb') as f:
        content = f.read()
    
    # Backup
    backup_file = f"{DRAGON_EYE_FILE}.backup_{datetime.now().strftime('%Y%m%d_%H%M%S')}"
    with open(backup_file, 'wb') as f:
        f.write(content)
    print(f"  Backup created: {backup_file}")
    
    # Replace zone 1205 with 72
    content = re.sub(
        rb'm_DefaultPositions\[7\]\.set\(\s*1205,',
        b'm_DefaultPositions[7].set(   72,',
        content
    )
    
    # Replace zone 1206 with 72
    content = re.sub(
        rb'm_DefaultPositions\[8\]\.set\(\s*1206,',
        b'm_DefaultPositions[8].set(   72,',
        content
    )
    
    # Update coordinates
    content = re.sub(
        rb'm_DefaultPositions\[7\]\.set\(\s*72,\s*62,\s*69',
        b'm_DefaultPositions[7].set(   72,  67, 168',
        content
    )
    content = re.sub(
        rb'm_DefaultPositions\[8\]\.set\(\s*72,\s*82,\s*52',
        b'm_DefaultPositions[8].set(   72,  68, 168',
        content
    )
    
    # Write back
    with open(DRAGON_EYE_FILE, 'wb') as f:
        f.write(content)
    
    print(f"  ✓ Fixed DragonEyeManager.cpp")

if __name__ == '__main__':
    print("==========================================")
    print("Fixing Zones 1205/1206 in Code")
    print("==========================================")
    print()
    
    try:
        fix_hero_item_manager()
        print()
        fix_dragon_eye_manager()
        print()
        print("==========================================")
        print("✓ Code Fix Complete!")
        print("==========================================")
        print()
        print("Next step: Rebuild the server")
        print("  cd src/server/gameserver && make clean && make -j16")
        print()
    except Exception as e:
        print(f"ERROR: {e}")
        sys.exit(1)

