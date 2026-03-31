#!/bin/bash
# Script 1: System Identity Report
# Author: Shreeram | Course: Open Source Software

# --- Variables ---
STUDENT_NAME="Shreeram"
SOFTWARE_CHOICE="Python"

# --- System info ---
KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
DISTRO=$(lsb_release -d | cut -f2)
CURRENT_DATE=$(date)

# --- Display ---
echo "================================"
echo " Open Source Audit — $STUDENT_NAME"
echo "================================"
echo "Software Choice : $SOFTWARE_CHOICE"
echo "Kernel          : $KERNEL"
echo "User            : $USER_NAME"
echo "Uptime          : $UPTIME"
echo "Distro          : $DISTRO"
echo "Date/Time       : $CURRENT_DATE"
echo "================================"
echo "The OS (Ubuntu) is licensed under the GNU GPL"
echo "================================"
