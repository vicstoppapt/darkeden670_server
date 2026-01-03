#!/bin/bash
# Fix code to remove zones 1205 and 1206 references
# This replaces hardcoded zone IDs with zone 72 (Ousters starting zone)

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
HERO_ITEM_FILE="$PROJECT_ROOT/src/server/gameserver/HeroItemManager.cpp"
DRAGON_EYE_FILE="$PROJECT_ROOT/src/server/gameserver/war/DragonEyeManager.cpp"

echo "=========================================="
echo "Disabling Zones 1205/1206 in Code"
echo "=========================================="
echo ""

# Backup files
echo "1. Creating backups..."
cp "$HERO_ITEM_FILE" "${HERO_ITEM_FILE}.backup_$(date +%Y%m%d_%H%M%S)"
cp "$DRAGON_EYE_FILE" "${DRAGON_EYE_FILE}.backup_$(date +%Y%m%d_%H%M%S)"
echo "   ✓ Backups created"
echo ""

# Fix HeroItemManager.cpp - replace zone 1205 with 72
echo "2. Fixing HeroItemManager.cpp..."
sed -i 's/m_OustersDefaultPositions\[4\]\.set( 1205,/m_OustersDefaultPositions[4].set(   72,/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[5\]\.set( 1205,/m_OustersDefaultPositions[5].set(   72,/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[6\]\.set( 1205,/m_OustersDefaultPositions[6].set(   72,/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[7\]\.set( 1205,/m_OustersDefaultPositions[7].set(   72,/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[8\]\.set( 1206,/m_OustersDefaultPositions[8].set(   72,/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[9\]\.set( 1206,/m_OustersDefaultPositions[9].set(   72,/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[10\]\.set( 1206,/m_OustersDefaultPositions[10].set(   72,/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[11\]\.set( 1206,/m_OustersDefaultPositions[11].set(   72,/g' "$HERO_ITEM_FILE"

# Update coordinates to use zone 72 coordinates (spread them out)
sed -i 's/m_OustersDefaultPositions\[4\]\.set(   72,  60,  69/m_OustersDefaultPositions[4].set(   72,  69, 162/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[5\]\.set(   72,  62,  66/m_OustersDefaultPositions[5].set(   72,  70, 162/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[6\]\.set(   72,  62,  71/m_OustersDefaultPositions[6].set(   72,  71, 162/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[7\]\.set(   72,  64,  69/m_OustersDefaultPositions[7].set(   72,  72, 162/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[8\]\.set(   72,  82,  54/m_OustersDefaultPositions[8].set(   72,  73, 162/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[9\]\.set(   72,  82,  55/m_OustersDefaultPositions[9].set(   72,  74, 162/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[10\]\.set(   72,  80,  52/m_OustersDefaultPositions[10].set(   72,  75, 162/g' "$HERO_ITEM_FILE"
sed -i 's/m_OustersDefaultPositions\[11\]\.set(   72,  84,  52/m_OustersDefaultPositions[11].set(   72,  76, 162/g' "$HERO_ITEM_FILE"

echo "   ✓ HeroItemManager.cpp updated"
echo ""

# Fix DragonEyeManager.cpp
echo "3. Fixing DragonEyeManager.cpp..."
sed -i 's/m_DefaultPositions\[7\]\.set( 1205,/m_DefaultPositions[7].set(   72,/g' "$DRAGON_EYE_FILE"
sed -i 's/m_DefaultPositions\[8\]\.set( 1206,/m_DefaultPositions[8].set(   72,/g' "$DRAGON_EYE_FILE"
sed -i 's/m_DefaultPositions\[7\]\.set(   72,  62,  69/m_DefaultPositions[7].set(   72,  67, 168/g' "$DRAGON_EYE_FILE"
sed -i 's/m_DefaultPositions\[8\]\.set(   72,  82,  52/m_DefaultPositions[8].set(   72,  68, 168/g' "$DRAGON_EYE_FILE"

echo "   ✓ DragonEyeManager.cpp updated"
echo ""

echo "=========================================="
echo "Code Fix Complete!"
echo "=========================================="
echo ""
echo "Next step: Rebuild the server"
echo "  cd src/server/gameserver && make clean && make -j16"
echo ""

