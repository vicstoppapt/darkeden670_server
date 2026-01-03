#!/bin/bash
# setup-docker.sh - Setup DarkEden Docker environment

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROD_DIR="$SCRIPT_DIR/../prod-environment/darkeden/vs"

echo "=========================================="
echo "DarkEden Docker Setup Script"
echo "=========================================="
echo ""

# Check if production binaries exist
if [ ! -f "$PROD_DIR/bin/loginserver" ]; then
    echo "❌ Error: loginserver binary not found at $PROD_DIR/bin/loginserver"
    exit 1
fi

if [ ! -f "$PROD_DIR/bin/sharedserver" ]; then
    echo "❌ Error: sharedserver binary not found at $PROD_DIR/bin/sharedserver"
    exit 1
fi

if [ ! -f "$PROD_DIR/bin/gameserver" ]; then
    echo "❌ Error: gameserver binary not found at $PROD_DIR/bin/gameserver"
    exit 1
fi

# Copy binaries
echo "📦 Copying binaries..."
cp "$PROD_DIR/bin/loginserver" "$SCRIPT_DIR/loginserver/"
cp "$PROD_DIR/bin/sharedserver" "$SCRIPT_DIR/sharedserver/"
cp "$PROD_DIR/bin/gameserver" "$SCRIPT_DIR/gameserver/"

# Make binaries executable
chmod +x "$SCRIPT_DIR/loginserver/loginserver"
chmod +x "$SCRIPT_DIR/sharedserver/sharedserver"
chmod +x "$SCRIPT_DIR/gameserver/gameserver"

echo "✅ Binaries copied"

# Copy libraries
echo "📚 Copying libraries..."
if [ ! -d "$PROD_DIR/lib" ]; then
    echo "❌ Error: lib directory not found at $PROD_DIR/lib"
    exit 1
fi

cp "$PROD_DIR/lib"/*.a "$SCRIPT_DIR/shared/lib/" 2>/dev/null || true
echo "✅ Libraries copied ($(ls -1 "$SCRIPT_DIR/shared/lib"/*.a 2>/dev/null | wc -l) files)"

# Copy data files
echo "🗂️  Copying data files (this may take a while)..."
if [ ! -d "$PROD_DIR/data" ]; then
    echo "⚠️  Warning: data directory not found at $PROD_DIR/data"
    echo "   Creating empty data directory..."
    mkdir -p "$SCRIPT_DIR/shared/data"
else
    rsync -a --progress "$PROD_DIR/data/" "$SCRIPT_DIR/shared/data/" || \
    cp -r "$PROD_DIR/data"/* "$SCRIPT_DIR/shared/data/" 2>/dev/null || true
    echo "✅ Data files copied ($(find "$SCRIPT_DIR/shared/data" -type f 2>/dev/null | wc -l) files)"
fi

# Copy scripts
echo "📜 Copying scripts..."
if [ ! -d "$PROD_DIR/script" ]; then
    echo "⚠️  Warning: script directory not found at $PROD_DIR/script"
    echo "   Creating empty script directory..."
    mkdir -p "$SCRIPT_DIR/shared/script"
else
    cp -r "$PROD_DIR/script"/* "$SCRIPT_DIR/shared/script/" 2>/dev/null || true
    echo "✅ Scripts copied ($(find "$SCRIPT_DIR/shared/script" -type f 2>/dev/null | wc -l) files)"
fi

echo ""
echo "=========================================="
echo "✅ Setup complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Review config files in docker/*/conf/"
echo "2. Build images: docker-compose build"
echo "3. Start services: docker-compose up -d"
echo "4. View logs: docker-compose logs -f"
echo ""

