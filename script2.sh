#!/bin/bash
# Script 2: FOSS Package Inspector - Git

PACKAGE="git"

echo "========================================="
echo "     FOSS PACKAGE INSPECTOR: GIT"
echo "========================================="
echo ""

# Check if package is installed
if command -v $PACKAGE &>/dev/null; then
    echo "✓ $PACKAGE is installed."
    echo ""
    echo "Package Details:"
    git --version
    echo ""
    
    echo "License Information:"
    echo "Git is licensed under GNU General Public License v2 (GPL v2)"
    echo ""
    
else
    echo "✗ $PACKAGE is NOT installed."
fi

# Philosophy note
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📖 GIT PHILOSOPHY NOTE:"
echo "Created by Linus Torvalds in 2005 after"
echo "BitKeeper revoked free access for Linux kernel developers."
echo "Git represents: Speed, Distributed Control,"
echo "and the belief that tools should be free and open."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "========================================="
