#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Shreeram | Course: Open Source Software
# This script asks the user 3 questions and generates
# a personalised open source philosophy statement

echo "================================"
echo " Open Source Manifesto Generator"
echo "================================"
echo ""
echo "Answer three questions to generate your manifesto."
echo ""

# --- Get user input ---
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# --- Get current date and username ---
DATE=$(date '+%d %B %Y')
AUTHOR=$(whoami)

# --- Output file name ---
OUTPUT="manifesto_$(whoami).txt"

# --- Compose the manifesto paragraph ---
echo "" > $OUTPUT
echo "Open Source Manifesto" >> $OUTPUT
echo "By: $AUTHOR | Date: $DATE" >> $OUTPUT
echo "==============================" >> $OUTPUT
echo "" >> $OUTPUT
echo "Every day I rely on $TOOL — a tool built freely and shared openly." >> $OUTPUT
echo "To me, freedom means $FREEDOM, and that is exactly what open source represents." >> $OUTPUT
echo "One day I hope to build $BUILD and share it with the world for free," >> $OUTPUT
echo "because knowledge grows when it is given away, not locked up." >> $OUTPUT
echo "This is my commitment to the open source philosophy." >> $OUTPUT
echo "" >> $OUTPUT
echo "-- $AUTHOR, $DATE" >> $OUTPUT

echo ""
echo "================================"
echo " Your manifesto has been saved!"
echo "================================"
echo ""

# --- Display the manifesto ---
cat $OUTPUT
