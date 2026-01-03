#!/bin/bash
# Script to update all hardcoded paths in modernization scripts
# This updates server/dev-workstation to server/dev-workstation

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODERNIZATION_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "=========================================="
echo "Updating Paths in Modernization Scripts"
echo "=========================================="
echo ""

# Find all shell scripts and update paths
echo "Updating shell scripts..."
find "$MODERNIZATION_DIR" -type f \( -name "*.sh" -o -name "*.py" \) -exec sed -i 's|/mnt/c/games/DarkEdenv670/server/dev-workstation|/mnt/c/games/DarkEdenv670/server/dev-workstation|g' {} \;
find "$MODERNIZATION_DIR" -type f \( -name "*.sh" -o -name "*.py" \) -exec sed -i 's|server/dev-workstation|server/dev-workstation|g' {} \;
find "$MODERNIZATION_DIR" -type f \( -name "*.sh" -o -name "*.py" \) -exec sed -i 's|/mnt/c/games/DarkEdenv670/server/prod-environment|/mnt/c/games/DarkEdenv670/server/prod-environment|g' {} \;
find "$MODERNIZATION_DIR" -type f \( -name "*.sh" -o -name "*.py" \) -exec sed -i 's|server/prod-environment|server/prod-environment|g' {} \;

echo "✓ Shell scripts updated"
echo ""

# Count remaining old paths
OLD_PATHS=$(grep -r "server/dev-workstation" "$MODERNIZATION_DIR" --include="*.sh" --include="*.py" 2>/dev/null | wc -l || echo "0")

if [ "$OLD_PATHS" -gt 0 ]; then
    echo "⚠️  Warning: $OLD_PATHS references to old paths still found"
    echo "   These may be in comments or documentation strings"
    echo ""
    echo "Remaining references:"
    grep -r "server/dev-workstation" "$MODERNIZATION_DIR" --include="*.sh" --include="*.py" 2>/dev/null | head -10 || true
else
    echo "✅ All script paths updated successfully!"
fi

echo ""
echo "=========================================="
echo "Path Update Complete"
echo "=========================================="

