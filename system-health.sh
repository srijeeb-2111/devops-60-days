#!/bin/bash

SERVER=$(hostname)
OS=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f2)
KERNEL=$(uname -r)
UPTIME=$(uptime -p)
MEMORY=$(free -h | awk '/Mem:/ {print $3 "/" $2}')
DISK=$(df -h / | awk 'NR==2 {print $3 "/" $2 " (" $5 ")"}')

echo "=================================="
echo "       LINUX SYSTEM HEALTH"
echo "=================================="

echo "Hostname: $SERVER"
echo "Operating System: $OS"
echo "Kernel: $KERNEL"
echo "Uptime: $UPTIME"
echo "Memory Used: $MEMORY"
echo "Root Disk Usage: $DISK"

echo "=================================="
