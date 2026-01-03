#!/bin/bash
# Script #25: Fix all SocketEncrypt and Assert include paths in LS directories

cd dev-workstation/src/Core

echo "=== Fixing SocketEncrypt and Assert include paths ==="

# Fix Cpackets/LS
cd Cpackets/LS
echo "Fixing Cpackets/LS..."
for f in *.cpp; do
    if [ -f "$f" ]; then
        # Fix SocketEncryptInputStream
        sed -i 's|#include "../SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' "$f"
        # Fix SocketEncryptOutputStream
        sed -i 's|#include "../SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' "$f"
        # Fix Assert
        sed -i 's|#include "Assert.h"|#include "../../Assert.h"|g' "$f"
    fi
done
echo "  Fixed Cpackets/LS"
echo ""

# Fix Spackets/LS
cd ../../Spackets/LS
echo "Fixing Spackets/LS..."
for f in *.cpp; do
    if [ -f "$f" ]; then
        sed -i 's|#include "../SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' "$f"
        sed -i 's|#include "../SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' "$f"
        sed -i 's|#include "Assert.h"|#include "../../Assert.h"|g' "$f"
    fi
done
echo "  Fixed Spackets/LS"
echo ""

# Fix Gpackets/LS
cd ../../Gpackets/LS
echo "Fixing Gpackets/LS..."
for f in *.cpp; do
    if [ -f "$f" ]; then
        sed -i 's|#include "../SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' "$f"
        sed -i 's|#include "../SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' "$f"
        sed -i 's|#include "Assert.h"|#include "../../Assert.h"|g' "$f"
    fi
done
echo "  Fixed Gpackets/LS"
echo ""

# Fix Lpackets/LS
cd ../../Lpackets/LS
echo "Fixing Lpackets/LS..."
for f in *.cpp; do
    if [ -f "$f" ]; then
        sed -i 's|#include "../SocketEncryptInputStream.h"|#include "../../SocketEncryptInputStream.h"|g' "$f"
        sed -i 's|#include "../SocketEncryptOutputStream.h"|#include "../../SocketEncryptOutputStream.h"|g' "$f"
        sed -i 's|#include "Assert.h"|#include "../../Assert.h"|g' "$f"
    fi
done
echo "  Fixed Lpackets/LS"
echo ""

echo "=== Done! ==="

