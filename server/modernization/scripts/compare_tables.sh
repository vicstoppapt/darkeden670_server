#!/bin/bash

# Script to compare tables in reference SQL files with current database

REF_DARKEDEN="/mnt/c/games/DarkEdenv670/server-master/initdb/DARKEDEN.sql"
REF_USERINFO="/mnt/c/games/DarkEdenv670/server-master/initdb/USERINFO.sql"
TEMP_DIR="/tmp/table_comparison"

mkdir -p "$TEMP_DIR"

echo "Extracting table names from reference DARKEDEN.sql..."
# Extract table names from CREATE TABLE statements
grep "CREATE TABLE" "$REF_DARKEDEN" | \
  sed "s/.*CREATE TABLE \`\([^\`]*\)\`.*/\1/" | \
  sort > "$TEMP_DIR/ref_darkeden_tables.txt"

echo "Extracting table names from reference USERINFO.sql..."
grep "CREATE TABLE" "$REF_USERINFO" | \
  sed "s/.*CREATE TABLE \`\([^\`]*\)\`.*/\1/" | \
  sort > "$TEMP_DIR/ref_userinfo_tables.txt"

echo "Getting current DARKEDEN tables..."
mysql -u elcastle -pelca005 DARKEDEN -e "SHOW TABLES;" 2>/dev/null | \
  tail -n +2 | sort > "$TEMP_DIR/current_darkeden_tables.txt"

echo "Getting current USERINFO tables..."
mysql -u elcastle -pelca005 USERINFO -e "SHOW TABLES;" 2>/dev/null | \
  tail -n +2 | sort > "$TEMP_DIR/current_userinfo_tables.txt"

echo ""
echo "=== DARKEDEN Database Comparison ==="
echo ""
REF_COUNT=$(wc -l < "$TEMP_DIR/ref_darkeden_tables.txt")
CUR_COUNT=$(wc -l < "$TEMP_DIR/current_darkeden_tables.txt")
echo "Reference SQL has: $REF_COUNT tables"
echo "Current database has: $CUR_COUNT tables"
echo ""

echo "Missing tables (in reference but not in current database):"
comm -23 "$TEMP_DIR/ref_darkeden_tables.txt" "$TEMP_DIR/current_darkeden_tables.txt" | head -30

echo ""
echo "Extra tables (in current but not in reference - may be OK):"
comm -13 "$TEMP_DIR/ref_darkeden_tables.txt" "$TEMP_DIR/current_darkeden_tables.txt" | head -30

echo ""
echo "=== USERINFO Database Comparison ==="
echo ""
REF_UI_COUNT=$(wc -l < "$TEMP_DIR/ref_userinfo_tables.txt")
CUR_UI_COUNT=$(wc -l < "$TEMP_DIR/current_userinfo_tables.txt")
echo "Reference SQL has: $REF_UI_COUNT tables"
echo "Current database has: $CUR_UI_COUNT tables"
echo ""

echo "Missing tables (in reference but not in current database):"
comm -23 "$TEMP_DIR/ref_userinfo_tables.txt" "$TEMP_DIR/current_userinfo_tables.txt"

echo ""
echo "Extra tables (in current but not in reference - may be OK):"
comm -13 "$TEMP_DIR/ref_userinfo_tables.txt" "$TEMP_DIR/current_userinfo_tables.txt"

echo ""
echo "=== Key Check: WorldDBInfo ==="
if grep -q "WorldDBInfo" "$TEMP_DIR/current_darkeden_tables.txt"; then
  echo "✅ WorldDBInfo table EXISTS in current database"
else
  echo "❌ WorldDBInfo table MISSING from current database"
fi

if grep -q "WorldDBInfo" "$TEMP_DIR/ref_darkeden_tables.txt"; then
  echo "✅ WorldDBInfo table EXISTS in reference SQL"
else
  echo "❌ WorldDBInfo table MISSING from reference SQL"
fi

