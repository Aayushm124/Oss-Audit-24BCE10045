#!/bin/bash
# Script 4: Log File Analyzer
# Author: Shreeram | Course: Open Source Software
# Usage: ./script4.sh /path/to/logfile keyword

# --- Command line arguments ---
LOGFILE=$1
KEYWORD=${2:-"ERROR"} # Default keyword is ERROR if none given

# --- Counter variable ---
COUNT=0

# --- Check if file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    exit 1
fi

echo "================================"
echo " Log File Analyzer"
echo "================================"
echo "File    : $LOGFILE"
echo "Keyword : $KEYWORD"
echo "--------------------------------"

# --- Read file line by line ---
while IFS= read -r LINE; do
    # Check if line contains keyword
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
        echo "Found : $LINE"
    fi
done < "$LOGFILE"

echo "--------------------------------"
echo "Total '$KEYWORD' occurrences : $COUNT"
echo "================================"

# --- Print last 3 matching lines ---
echo ""
echo " Last 3 matching lines:"
echo "================================"
grep -i "$KEYWORD" "$LOGFILE" | tail -3
echo "================================"
