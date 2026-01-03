#!/bin/bash
# Local script to build using Docker (for testing CI/CD locally)

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"

echo "=========================================="
echo "DarkEden v670 - Local Docker Build"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

# Build the build image
print_status "Building Docker build image..."
docker build -t darkeden-builder:latest -f "$SCRIPT_DIR/Dockerfile.build" "$SCRIPT_DIR"

# Run the build
print_status "Running build inside Docker container..."
docker run --rm \
    -v "$PROJECT_ROOT:/workspace" \
    -w /workspace/server/docker \
    darkeden-builder:latest \
    bash -c "cd /workspace/server/docker && bash build-in-docker.sh"

echo ""
print_status "✓ Build complete! Binaries are in: server/dev-workstation/bin/"
print_status "You can test them locally or use them for deployment."

