#!/bin/bash
# Fix Makefile dependency issues
# This script fixes common dependency problems that cause "multiple target patterns" errors

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$( cd "$SCRIPT_DIR/../.." && pwd )"
SRC_DIR="$PROJECT_ROOT/dev-workstation/src"

echo "Fixing Makefile dependency issues..."

find "$SRC_DIR" -name "Makefile" -type f | while read makefile; do
    # Create backup
    cp "$makefile" "${makefile}.depfix.bak" 2>/dev/null || true
    
    # First pass: Remove standalone backslashes (they cause "missing separator" errors)
    sed '/^[ \t]*\\[ \t]*$/d' "$makefile" > "${makefile}.tmp1" && mv "${makefile}.tmp1" "$makefile"
    
    # Second pass: Remove ALL lines with /usr/include or /usr/lib
    # These are auto-generated system header dependencies that cause "missing separator" errors
    # Removing them is safe - make will work without these auto-generated dependencies
    grep -v '/usr/include' "$makefile" > "${makefile}.tmp2" && mv "${makefile}.tmp2" "$makefile"
    grep -v '/usr/lib' "$makefile" > "${makefile}.tmp2" && mv "${makefile}.tmp2" "$makefile"
    
    # Fix broken continuation lines: Remove backslashes from lines that are now orphaned
    # After removing /usr/include lines, some lines ending with \ have nothing to continue
    # Simple approach: if a line ends with \ and the next non-empty line doesn't start with space/tab, remove the \
    # For now, just remove \ from lines that are empty except for the backslash
    sed 's/^[ \t]*\\[ \t]*$//' "$makefile" > "${makefile}.tmp2a" && mv "${makefile}.tmp2a" "$makefile"
    # Remove trailing backslashes from dependency rule lines if they're now at end of rule
    # This is a simple heuristic: if line has .o: and ends with \, and we just removed system headers, it might be orphaned
    # But we'll be conservative and only fix obviously broken cases
    
    # Third pass: Remove orphaned lines with bare header names (ctime, stdarg.h, iosfwd, etc.)
    # These are system headers without paths that are orphaned after removing /usr/include lines
    # Pattern: lines starting with spaces, containing bare header names, no colon (no target)
    # Include more header names that might appear
    grep -v '^[ \t]\+\(ctime\|stdarg\.h\|iosfwd\|utility\|limits\.h\|float\.h\|wchar\.h\|stdio\.h\|stdlib\.h\|math\.h\|exception\|new\|list\|climits\|string\.h\|time\.h\)[ \t]*\(\\\)\?$' "$makefile" > "${makefile}.tmp3" && mv "${makefile}.tmp3" "$makefile" || true
    
    # Fourth pass: Remove lines with "using/" paths (these are STLPort references)
    grep -v '^[ \t].*using/' "$makefile" > "${makefile}.tmp4" && mv "${makefile}.tmp4" "$makefile" || true
    
    # Fifth pass: Remove old GCC 4.1.1 paths (these don't exist on modern systems)
    grep -v '/usr/lib/gcc/i386-redhat-linux/4\.1\.1/' "$makefile" > "${makefile}.tmp5" && mv "${makefile}.tmp5" "$makefile" || true
    
    # Sixth pass: Remove remaining orphaned header lines (aggressive cleanup)
    # Remove lines that contain only header names - these are orphaned after removing system paths
    # Pattern 1: Lines with .h files (header files) that don't have a path and no colon
    # This catches lines like "stdlib.h \" or "limits.h \"
    grep -v '^[ \t]*[a-zA-Z_][a-zA-Z0-9_]*\.h[ \t]*\(\\\)\?$' "$makefile" > "${makefile}.tmp6a" && mv "${makefile}.tmp6a" "$makefile" || true
    # Pattern 2: Lines with bare C++ header names (no .h extension)
    # Include standard library names like "map", "functional", "vector", etc.
    # Also include STL container types that were incorrectly added as dependencies: slist, hash_map
    # Match lines that have one or more header names separated by spaces, optional backslash, end of line
    # Use -E for extended regex, and match literal backslash with \\
    # Pattern: optional leading spaces, then one or more header names (each followed by spaces), then optional backslash
    # This handles both "iosfwd utility \" and "  iosfwd utility \" formats
    grep -vE '^[ \t]*((ctime|iosfwd|utility|climits|exception|new|list|iostream|cstdio|cstring|cstdlib|stdarg|map|functional|vector|string|algorithm|memory|iterator|slist|hash_map|fstream|ifstream|ofstream|sstream|istream|ostream|streambuf|ios|iomanip)[ \t]+)*(ctime|iosfwd|utility|climits|exception|new|list|iostream|cstdio|cstring|cstdlib|stdarg|map|functional|vector|string|algorithm|memory|iterator|slist|hash_map|fstream|ifstream|ofstream|sstream|istream|ostream|streambuf|ios|iomanip)[ \t]*(\\[ \t]*)?$' "$makefile" > "${makefile}.tmp6b" && mv "${makefile}.tmp6b" "$makefile" || true
    
    # Pattern 2b: Remove standalone lines with just these container types (they appear as dependencies on their own line)
    # These are orphaned dependency lines that reference C++ types, not files
    grep -vE '^[ \t]*(slist|hash_map|vector|map|list|string|functional)[ \t]*$' "$makefile" > "${makefile}.tmp6b2" && mv "${makefile}.tmp6b2" "$makefile" || true
    
    # Pattern 2c: Remove these container type names and C++ headers from dependency lines where they appear alongside other dependencies
    # Example: "GCActiveGuildList.h slist" should become "GCActiveGuildList.h"
    # Use sed to remove these words when they appear as standalone words (word boundaries)
    sed 's/[ \t]\+\(slist\|hash_map\|vector\|map\|list\|string\|functional\|fstream\|ifstream\|ofstream\|sstream\|istream\|ostream\|streambuf\|ios\|iomanip\|iostream\|cstdio\|cstring\|cstdlib\)[ \t]*\(\\\)\?$//' "$makefile" > "${makefile}.tmp6c" && mv "${makefile}.tmp6c" "$makefile" || true
    # Also remove them from the middle of lines (with spaces before and after)
    sed 's/[ \t]\+\(slist\|hash_map\|vector\|map\|list\|string\|functional\|fstream\|ifstream\|ofstream\|sstream\|istream\|ostream\|streambuf\|ios\|iomanip\|iostream\|cstdio\|cstring\|cstdlib\)[ \t]\+/ /g' "$makefile" > "${makefile}.tmp6c2" && mv "${makefile}.tmp6c2" "$makefile" || true
    # Pattern 3: Remove "using/" lines (STLPort references) - be more specific
    grep -v '^[ \t]*using\/' "$makefile" > "${makefile}.tmp6c" && mv "${makefile}.tmp6c" "$makefile" || true
    
    # Pattern 3b: Remove orphaned STL header lines (stl_*.h files)
    # These are internal STL implementation headers that shouldn't be dependencies
    # Match lines that start with stl_*.h (not indented, so not continuation lines)
    # and don't have a colon (not a target), and may have multiple stl headers
    grep -vE '^stl_[a-zA-Z0-9_]*\.h[ \t]*(stl_[a-zA-Z0-9_]*\.h[ \t]*)*(\\[ \t]*)?$' "$makefile" > "${makefile}.tmp6d" && mv "${makefile}.tmp6d" "$makefile" || true
    # Also remove lines that start with spaces but only contain stl_*.h headers (orphaned continuation lines)
    grep -vE '^[ \t]+stl_[a-zA-Z0-9_]*\.h[ \t]*(stl_[a-zA-Z0-9_]*\.h[ \t]*)*(\\[ \t]*)?$' "$makefile" > "${makefile}.tmp6d2" && mv "${makefile}.tmp6d2" "$makefile" || true
    
    # Pattern 3c: Remove orphaned continuation lines that start with paths
    # These are lines like "../Core/types/SystemTypes.h \" or "../Core/Utility.h" that are orphaned
    # Use awk to check if previous line ends with \ or is blank before removing
    if command -v awk >/dev/null 2>&1; then
        awk '
        {
            if (NR > 1 && $0 ~ /^\.\.\// && $0 !~ /:/) {
                if (prev_line ~ /^[ \t]*$/ || prev_line !~ /\\$/) {
                    prev_line = $0
                    next
                }
            }
            if (NR > 1) {
                print prev_line
            }
            prev_line = $0
        }
        END {
            if (!(prev_line ~ /^\.\.\// && prev_line !~ /:/)) {
                print prev_line
            }
        }
        ' "$makefile" > "${makefile}.tmp6e" 2>/dev/null && mv "${makefile}.tmp6e" "$makefile" || true
    else
        # Fallback: simple grep (less accurate but safer)
        grep -vE '^\.\./[^:]*$' "$makefile" > "${makefile}.tmp6e" && mv "${makefile}.tmp6e" "$makefile" || true
    fi
    # Additional pass: Remove any remaining orphaned lines starting with ../ that don't have a colon
    # This catches cases where the awk script might have missed (e.g., if awk failed silently)
    # Only remove if line doesn't start with spaces (not a continuation line) and doesn't have a colon
    grep -vE '^\.\./[^:]*$' "$makefile" > "${makefile}.tmp6f" && mv "${makefile}.tmp6f" "$makefile" || true
    
    # Pattern 3d: Remove system headers from dependency lists
    # System headers like pthread.h, stdio.h, etc. shouldn't be in dependency lists
    # Remove them when they appear as standalone dependencies (not as part of paths)
    # Use sed to remove these from dependency lines
    sed 's/[ \t]\+\(pthread\.h\|stdio\.h\|stdlib\.h\|string\.h\|unistd\.h\|sys\/types\.h\|sys\/socket\.h\|netinet\/in\.h\|arpa\/inet\.h\|errno\.h\|fcntl\.h\|signal\.h\|time\.h\|sys\/time\.h\|sys\/stat\.h\|dirent\.h\|dlfcn\.h\)[ \t]*\(\\\)\?$//' "$makefile" > "${makefile}.tmp6g" && mv "${makefile}.tmp6g" "$makefile" || true
    # Also remove them from the middle of dependency lines
    sed 's/[ \t]\+\(pthread\.h\|stdio\.h\|stdlib\.h\|string\.h\|unistd\.h\|sys\/types\.h\|sys\/socket\.h\|netinet\/in\.h\|arpa\/inet\.h\|errno\.h\|fcntl\.h\|signal\.h\|time\.h\|sys\/time\.h\|sys\/stat\.h\|dirent\.h\|dlfcn\.h\)[ \t]\+/ /g' "$makefile" > "${makefile}.tmp6g2" && mv "${makefile}.tmp6g2" "$makefile" || true
    # Pattern 4: Remove orphaned backslashes from continuation lines
    # If a line ends with \ but is followed by empty line or new rule, the \ is orphaned
    # We'll handle this by removing backslashes from lines that are clearly orphaned
    # For now, skip this - it's complex and might break valid rules
    
    # Seventh pass: Fix orphaned backslashes
    # If a line ends with \ but is followed by an empty line or a new rule, remove the backslash
    if command -v awk >/dev/null 2>&1; then
        awk '{
            if (NR > 1) {
                if (prev_line ~ /\\$/ && ($0 ~ /^[ \t]*$/ || ($0 ~ /^[^ \t#]/ && $0 ~ /:/))) {
                    sub(/[ \t]*\\$/, "", prev_line)
                }
                print prev_line
            }
            prev_line = $0
        }
        END {
            if (prev_line ~ /\\$/) {
                sub(/[ \t]*\\$/, "", prev_line)
            }
            print prev_line
        }' "$makefile" > "${makefile}.tmp7" 2>/dev/null && mv "${makefile}.tmp7" "$makefile" || true
    fi
    
    # Clean up backup if no changes were made
    if diff -q "$makefile" "${makefile}.depfix.bak" > /dev/null 2>&1; then
        rm -f "${makefile}.depfix.bak"
    fi
done

echo "Dependency fixes applied!"

