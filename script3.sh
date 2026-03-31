#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Shreeram | Course: Open Source Software

# --- List of directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "================================"
echo " Disk and Permission Auditor"
echo "================================"

# --- Loop through each directory ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Get permissions, owner and group
        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        # Get size of directory
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        echo "$DIR"
        echo "  Permissions : $PERMS"
        echo "  Size        : $SIZE"
        echo "--------------------------------"
    else
        echo "$DIR does not exist on this system"
    fi
done

# --- Check Python config directory ---
echo ""
echo " Checking Python directory..."
echo "================================"
PYDIR="/usr/lib/python3"
if [ -d "$PYDIR" ]; then
    PERMS=$(ls -ld $PYDIR | awk '{print $1, $3, $4}')
    echo "Python Dir  : $PYDIR"
    echo "Permissions : $PERMS"
else
    echo "Python directory not found at $PYDIR"
fi
echo "================================"
