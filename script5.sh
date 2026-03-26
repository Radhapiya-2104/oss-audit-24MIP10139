#!/bin/bash
# Script 5: Open Source Manifesto Generator

echo "========================================="
echo "   OPEN SOURCE MANIFESTO GENERATOR"
echo "========================================="
echo ""

echo "Answer these three questions:"
echo ""

read -p "1. Open-source tool you use every day: " TOOL
read -p "2. What does 'freedom' mean to you? (one word): " FREEDOM
read -p "3. What would you build and share freely? " BUILD

DATE=$(date "+%B %d, %Y")
OUTPUT="manifesto_$(whoami)_$(date +%Y%m%d).txt"

cat > "$OUTPUT" << EOF2
========================================
     OPEN SOURCE MANIFESTO
========================================
Date: $DATE
Author: $(whoami)
Chosen Software: Git

I use $TOOL every day, and it empowers me.

To me, freedom means $FREEDOM.

I would build $BUILD and share it freely with the world.

"Standing on the shoulders of giants" — I acknowledge
the open source community that makes innovation possible.

This project on Git has taught me that open source
is not just about code — it's about collaboration,
transparency, and shared progress.

========================================
EOF2

echo ""
echo "✅ Manifesto saved to: $OUTPUT"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cat "$OUTPUT"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "========================================="
