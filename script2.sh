#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Shreeram | Course: Open Source Software

# --- Package to check ---
PACKAGE="python3"

# --- Check if package is installed ---
if dpkg -l $PACKAGE &>/dev/null; then
    echo "================================"
    echo " Package Inspector — $PACKAGE"
    echo "================================"
    # Print version and license info
    dpkg -l $PACKAGE | grep -E 'ii'
    echo ""
    echo "Version : $(python3 --version)"
    echo "License : Python Software Foundation License"
    echo "================================"
else
    echo "$PACKAGE is NOT installed."
fi

# --- Philosophy note based on package name ---
case $PACKAGE in
    python3)
        echo "Python: a language built openly for everyone"
        echo "Created by Guido van Rossum and shared freely"
        ;;
    httpd)
        echo "Apache: the web server that built the open internet"
        ;;
    mysql)
        echo "MySQL: open source at the heart of millions of apps"
        ;;
    firefox)
        echo "Firefox: a nonprofit fighting for an open web"
        ;;
esac
echo "================================"
