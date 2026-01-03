#!/bin/bash
# Script to fix all corrupted zone files that have byte order issues
# All files show "invalid version length: 268435456" which indicates byte order problem

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)/data"
PYTHON_FIX_SCRIPT="$SCRIPT_DIR/fix_zone_byteorder.py"

echo "=========================================="
echo "Fixing All Corrupted Zone Files"
echo "=========================================="
echo ""

# List of all corrupted files from the analysis
CORRUPTED_FILES=(
    "eslania_se.smp"
    "drobeta_ne.smp"
    "drobeta_nw.smp"
    "drobeta_se.smp"
    "drobeta_sw.smp"
    "rodin_ne.smp"
    "rodin_nw.smp"
    "rodin_se.smp"
    "rodin_sw.smp"
    "timore_ne.smp"
    "timore_nw.smp"
    "timore_se.smp"
    "timore_sw.smp"
    "perona_ne_renewal.smp"
    "perona_nw_renewal.smp"
    "perona_se.smp"
    "perona_sw_renewal.smp"
    "adam_new_e.smp"
    "adam_new_c.smp"
    "adam_new_w.smp"
    "castalo_ne.smp"
    "vranco_ne.smp"
    "vranco_nw.smp"
    "vranco_se.smp"
    "vranco_sw.smp"
    "slayers_training.smp"
    "eslania_dungeon.smp"
    "kali_cave.smp"
    "tunnel_peiac.smp"
    "castle_rasen_1_1.smp"
    "castle_rasen_1_2.smp"
    "castle_rasen_2_2.smp"
    "rasen_battlezone.smp"
    "drobeta_dungeon_v1f.smp"
    "castle_octavus.smp"
    "castle_tertius.smp"
    "castle_septimus.smp"
    "castle_quartus.smp"
    "castle_pentanus.smp"
    "castle_hexserius.smp"
    "ousters_dungeon02.smp"
    "ousters_dungeon03.smp"
)

echo "Processing ${#CORRUPTED_FILES[@]} corrupted files..."
echo ""

# Use Python script to fix all files
cd "$DATA_DIR" || exit 1

python3 "$PYTHON_FIX_SCRIPT" "${CORRUPTED_FILES[@]}"

echo ""
echo "=========================================="
echo "Fix Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Run: ./scripts/diagnose/analyze_missing_zones.sh"
echo "  2. Restart gameserver to test if zones load correctly"

