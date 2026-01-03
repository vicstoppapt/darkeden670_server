#!/bin/bash
# DarkEden v670 Server - Automated Build Script
# This script automates the entire build process:
# 1. Updates Makefiles for modern Linux
# 2. Fixes dependency issues
# 3. Builds all server components
# 4. Handles errors and provides feedback
#
# Designed to be reusable for Docker builds in the future

# Don't use set -e - we handle errors manually for better feedback

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Detect project root
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SRC_DIR="$PROJECT_ROOT/src"
BIN_DIR="$PROJECT_ROOT/bin"
LIB_DIR="$PROJECT_ROOT/lib"

# Build configuration
BUILD_TARGET="${1:-all}"  # all, allloginserver, allgameserver, allsharedserver
VERBOSE="${2:-}"  # Set to "verbose" for detailed output

print_info "=========================================="
print_info "DarkEden v670 Server - Automated Build"
print_info "=========================================="
print_info "Project root: $PROJECT_ROOT"
print_info "Source directory: $SRC_DIR"
print_info "Build target: $BUILD_TARGET"
print_info "=========================================="
echo ""

# Check if we're in the right directory
if [ ! -d "$SRC_DIR" ]; then
    print_error "Cannot find 'src' directory. Are you in the dev-workstation directory?"
    exit 1
fi

# Step 1: Update Makefiles
print_info "Step 1/5: Updating Makefiles for Ubuntu 24 compatibility..."
if [ -f "$PROJECT_ROOT/update_makefiles.sh" ]; then
    bash "$PROJECT_ROOT/update_makefiles.sh"
    print_success "Makefiles updated"
else
    print_warning "update_makefiles.sh not found, skipping Makefile updates"
fi
echo ""

# Step 2: Fix dependency issues in Makefiles
print_info "Step 2/5: Fixing dependency issues..."
if [ -f "$PROJECT_ROOT/fix_dependencies.sh" ]; then
    bash "$PROJECT_ROOT/fix_dependencies.sh"
    print_success "Dependency fixes applied"
else
    print_warning "fix_dependencies.sh not found, skipping dependency fixes"
fi
echo ""

# Step 3: Clean previous build (optional, but recommended)
print_info "Step 3/5: Cleaning previous build artifacts..."
cd "$SRC_DIR"
if [ "$BUILD_TARGET" = "all" ]; then
    make clean 2>/dev/null || print_warning "Clean failed (this is OK if no previous build)"
else
    make "clean${BUILD_TARGET#all}" 2>/dev/null || print_warning "Clean failed (this is OK if no previous build)"
fi

# Also clean object files recursively to ensure clean rebuild
print_info "Cleaning all object files for clean rebuild..."
find "$SRC_DIR" -name "*.o" -type f -delete 2>/dev/null || true
find "$SRC_DIR" -name "*.gs.o" -type f -delete 2>/dev/null || true
find "$SRC_DIR" -name "*.ls.o" -type f -delete 2>/dev/null || true
find "$SRC_DIR" -name "*.ss.o" -type f -delete 2>/dev/null || true
find "$SRC_DIR" -name "*.us.o" -type f -delete 2>/dev/null || true

print_success "Clean completed"
echo ""

       # Step 4: Create necessary directories and clean incompatible libraries/object files
       print_info "Step 4/5: Creating build directories and cleaning incompatible libraries..."
       mkdir -p "$BIN_DIR" "$LIB_DIR" "$PROJECT_ROOT/log" "$PROJECT_ROOT/temp"
       
       # Remove incompatible libraries (they'll be rebuilt)
       print_info "Removing incompatible libraries for clean rebuild..."
       rm -f "$LIB_DIR"/lib*.a 2>/dev/null || true
       
       # Also aggressively clean all object files to ensure clean rebuild
       # This is critical - old object files from previous builds can cause incompatible libraries
       print_info "Removing all object files for clean rebuild..."
       find "$SRC_DIR" -name "*.o" -type f -delete 2>/dev/null || true
       find "$SRC_DIR" -name "*.gs.o" -type f -delete 2>/dev/null || true
       find "$SRC_DIR" -name "*.ls.o" -type f -delete 2>/dev/null || true
       find "$SRC_DIR" -name "*.ss.o" -type f -delete 2>/dev/null || true
       find "$SRC_DIR" -name "*.us.o" -type f -delete 2>/dev/null || true
       find "$SRC_DIR" -name "*.uc.o" -type f -delete 2>/dev/null || true
       
       # Verify architecture - ensure we're building for 64-bit
       print_info "Verifying build architecture..."
       ARCH=$(uname -m)
       if [ "$ARCH" != "x86_64" ]; then
           print_warning "Unexpected architecture: $ARCH (expected x86_64)"
       else
           print_info "Building for architecture: $ARCH"
       fi
       
       print_success "Directories created and libraries cleaned"
       echo ""

# Step 5: Build the server
print_info "Step 5/5: Building server (target: $BUILD_TARGET)..."
print_info "This may take several minutes..."
echo ""

cd "$SRC_DIR"

# Set make flags (no -j flag - use make's default)
MAKE_FLAGS=""
if [ "$VERBOSE" = "verbose" ]; then
    MAKE_FLAGS="VERBOSE=1"
fi

# Build with error handling
# Use set -o pipefail to catch errors through tee
set -o pipefail
BUILD_START_TIME=$(date +%s)
if make $MAKE_FLAGS "$BUILD_TARGET" 2>&1 | tee "$PROJECT_ROOT/log/build.log"; then
    set +o pipefail
    BUILD_END_TIME=$(date +%s)
    BUILD_DURATION=$((BUILD_END_TIME - BUILD_START_TIME))
    print_success "Build completed successfully in ${BUILD_DURATION} seconds!"
    echo ""
    
    # Check for built binaries
    print_info "Checking for built binaries..."
    BINARIES_FOUND=0
    
    case "$BUILD_TARGET" in
        allloginserver)
            if [ -f "$BIN_DIR/loginserver" ]; then
                print_success "✓ loginserver binary found"
                BINARIES_FOUND=$((BINARIES_FOUND + 1))
            fi
            ;;
        allgameserver)
            if [ -f "$BIN_DIR/gameserver" ]; then
                print_success "✓ gameserver binary found"
                BINARIES_FOUND=$((BINARIES_FOUND + 1))
            fi
            ;;
        allsharedserver)
            if [ -f "$BIN_DIR/sharedserver" ]; then
                print_success "✓ sharedserver binary found"
                BINARIES_FOUND=$((BINARIES_FOUND + 1))
            fi
            ;;
        all)
            if [ -f "$BIN_DIR/loginserver" ]; then
                print_success "✓ loginserver binary found"
                BINARIES_FOUND=$((BINARIES_FOUND + 1))
            fi
            if [ -f "$BIN_DIR/gameserver" ]; then
                print_success "✓ gameserver binary found"
                BINARIES_FOUND=$((BINARIES_FOUND + 1))
            fi
            if [ -f "$BIN_DIR/sharedserver" ]; then
                print_success "✓ sharedserver binary found"
                BINARIES_FOUND=$((BINARIES_FOUND + 1))
            fi
            ;;
    esac
    
    if [ $BINARIES_FOUND -eq 0 ]; then
        print_warning "No binaries found in $BIN_DIR"
        print_warning "Check build log: $PROJECT_ROOT/log/build.log"
    else
        print_success "Found $BINARIES_FOUND binary/binaries"
    fi
    
    echo ""
    print_info "Build artifacts location:"
    echo "  Binaries: $BIN_DIR"
    echo "  Libraries: $LIB_DIR"
    echo "  Build log: $PROJECT_ROOT/log/build.log"
    echo ""
    print_success "=========================================="
    print_success "Build completed successfully!"
    print_success "=========================================="
    set +o pipefail
    exit 0
else
    set +o pipefail
    BUILD_END_TIME=$(date +%s)
    BUILD_DURATION=$((BUILD_END_TIME - BUILD_START_TIME))
    print_error "Build failed after ${BUILD_DURATION} seconds"
    echo ""
    print_error "=========================================="
    print_error "Build failed! Common issues:"
    print_error "=========================================="
    echo ""
    print_info "1. Check the build log for specific errors:"
    echo "   tail -n 50 $PROJECT_ROOT/log/build.log"
    echo ""
    print_info "2. Common issues and solutions:"
    echo "   - Missing dependencies: Run setup_wsl.sh"
    echo "   - Makefile errors: Check for 'multiple target patterns'"
    echo "   - Compilation errors: May need code fixes for GCC 13"
    echo "   - Missing libraries: Check library paths in Makefiles"
    echo ""
    print_info "3. Try building individual components:"
    echo "   ./build.sh allloginserver"
    echo "   ./build.sh allgameserver"
    echo "   ./build.sh allsharedserver"
    echo ""
    print_info "4. For verbose output:"
    echo "   ./build.sh $BUILD_TARGET verbose"
    echo ""
    exit 1
fi

