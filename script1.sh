#!/bin/bash
#Script 1: System Identity Report
echo"===================================="
echo"      SYSTEM IDENTITY REPORT        "
echo"===================================="
echo""

# Linux distribution name
echo "Linux Distribution:"
cat /etc/os-release | grep "PRETTY_NAME" | cut -d'"' -f2
echo ""

# Kernel version
echo "Kernel Version:"
uname -r
echo ""

# Current logged-in user
echo "Current User:"
whoami
echo ""

# Home directory
echo "Home Directory:"
echo $HOME
echo ""

# System uptime
echo "System Uptime:"
uptime -p
echo ""

# Current date and time
echo "Current Date & Time:"
date
echo ""

# Open source license
echo "OS License:"
echo "Ubuntu is released under the GNU General Public License (GPL)"
echo "========================================="
