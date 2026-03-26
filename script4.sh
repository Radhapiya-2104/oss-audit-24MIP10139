#!/bin/bash
# Script 4: Log File Analyzer

LOGFILE=${1:-/var/log/syslog}
KEYWORD=${2:-"error"}
COUNT=0

echo "========================================="
echo "        LOG FILE ANALYZER"
echo "========================================="
echo ""

if [ ! -f "$LOGFILE" ]; then
    echo "❌ File $LOGFILE not found."
    echo ""
    echo "Try one of these instead:"
    ls /var/log/*.log 2>/dev/null | head -5
    echo ""
    echo "Usage: ./script4.sh [logfile] [keyword]"
    echo "Example: ./script4.sh /var/log/dpkg.log installed"
    exit 1
fi

echo "Analyzing: $LOGFILE"
echo "Searching for: $KEYWORD"
echo ""

while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📊 Found $COUNT occurrences"
echo ""

if [ $COUNT -gt 0 ]; then
    echo "📝 Last 5 matches:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
fi
echo ""
echo "========================================="
