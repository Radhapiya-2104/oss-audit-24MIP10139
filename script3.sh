#!/bin/bash
# Script 3: Disk and Permission Auditor

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "========================================="
echo "     DISK & PERMISSION AUDIT REPORT"
echo "========================================="
echo ""

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        echo "📁 $DIR"
        echo "   Permissions: $PERMS"
        echo "   Size: $SIZE"
        echo ""
    else
        echo "⚠️  $DIR does not exist on this system"
        echo ""
    fi
done

# Check Git config
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔧 GIT CONFIGURATION AUDIT:"
if [ -f ~/.gitconfig ]; then
    echo "Git config file exists"
    echo "User: $(git config --global user.name 2>/dev/null)"
    echo "Email: $(git config --global user.email 2>/dev/null)"
else
    echo "Git config not found. Configure with:"
    echo "git config --global user.name 'Your Name'"
    echo "git config --global user.email 'your@email.com'"
fi
echo ""
echo "========================================="
