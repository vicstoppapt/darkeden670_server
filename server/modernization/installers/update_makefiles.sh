#!/bin/bash
# Helper script to update Makefile paths for Ubuntu 24
# Works on Windows filesystems mounted in WSL

# This script is in modernization/installers/, so go up two levels to server/
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"
SRC_DIR="$PROJECT_ROOT/dev-workstation/src"

echo "Updating Makefiles for Ubuntu 24 compatibility..."

# Find all Makefiles
find "$SRC_DIR" -name "Makefile" -type f | while read makefile; do
    echo "Processing: $makefile"
    
    # Backup original (skip if on Windows filesystem - will fail gracefully)
    cp "$makefile" "$makefile.bak.$(date +%Y%m%d)" 2>/dev/null || true
    
    # Create temp file for all edits (use process ID to avoid conflicts)
    temp_file="${makefile}.tmp.$$"
    cp "$makefile" "$temp_file"
    
    # Update MySQL path (if using old path)
    sed 's|/usr/local/lib/mysql|/usr/lib/x86_64-linux-gnu|g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    sed 's|/usr/local/mysql/lib/mysql|/usr/lib/x86_64-linux-gnu|g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Remove STL include directory (use standard C++ headers instead)
    sed 's|STLDIR.*=.*/usr/include/STL|# STLDIR removed - using standard C++ headers|g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    sed 's|-I$(STLDIR)||g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    sed 's|-I/usr/include/STL||g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Remove problematic dependency lines - SIMPLER APPROACH
    # Just remove entire lines that contain ONLY system/STL headers
    # This is safer than trying to edit in-place
    
    # Remove lines that are ONLY system headers (with or without backslash)
    sed '/^[ \t]*\(iostream\|cstddef\|stddef\.h\|string\.h\|cstring\|time\.h\|stdio\.h\|cstdio\|list\|exception\|new\)[ \t]*\(\\\)\?$/d' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Remove lines that are ONLY stl/ references
    sed '/^[ \t]*stl\/.*$/d' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Remove lines with old GCC 4.1.1 paths
    sed '/\/usr\/lib\/gcc\/i386-redhat-linux\/4\.1\.1\//d' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Remove /usr/include/STL/ from any remaining lines
    sed 's|/usr/include/STL/||g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Remove system header words from lines that have other content too
    # Be very careful - only remove if it's a standalone word
    sed 's/\([ \t]\+\)\(iostream\|cstddef\|stddef\.h\|string\.h\|cstring\|time\.h\|stdio\.h\|cstdio\|list\|exception\|new\)\([ \t]\+\)/\1/g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    sed 's/\([ \t]\+\)\(iostream\|cstddef\|stddef\.h\|string\.h\|cstring\|time\.h\|stdio\.h\|cstdio\|list\|exception\|new\)\([ \t]*\\\)\?$//' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Remove stl/ references from lines (but keep the line)
    sed 's/[ \t]\+stl\/[^ \t]*//g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Clean up: remove lines that are now empty (but keep continuation backslashes if they were there)
    # This is tricky - we'll leave empty lines for now and let make handle it
    
    # Add C++98 standard flag if not present
    if ! grep -q "std=c++98\|std=gnu++98" "$temp_file"; then
        sed 's/CCFLAGS.*=.*-Wall/CCFLAGS = -Wall -std=c++98/g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    fi
    
    # Remove STLPort library link (use modern STL)
    sed 's/-lstlport//g' "$temp_file" > "${temp_file}.2" && mv "${temp_file}.2" "$temp_file"
    
    # Replace original with modified file
    mv "$temp_file" "$makefile"
    
    # Clean up any leftover temp files
    rm -f "${makefile}.tmp."* 2>/dev/null || true
done

echo "Makefiles updated! Review changes before building."
