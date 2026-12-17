#!/bin/bash
# Script Name: disk_monitor.sh
# Description: Monitors Linux disk usage, memory, and CPU load.

THRESHOLD=80

echo "=========================================="
echo "   SYSTEM HEALTH REPORT - $(date)"
echo "=========================================="

# Check CPU Load
echo -e "\n[1] CPU Load Average:"
uptime | awk -F'load average:' '{ print $2 }'

# Check Memory Usage
echo -e "\n[2] Memory Usage (MB):"
free -m | awk 'NR==2{printf "Used: %sMB / Total: %sMB (%.2f%%)\n", $3, $2, $3*100/$2 }'

# Check Disk Usage
echo -e "\n[3] Disk Usage Status:"
df -h | grep -vE '^Filesystem|tmpfs|cdrom' | awk '{ print $5 " " $1 " (" $6 ")" }' | while read output;
do
  usage=$(echo $output | awk '{ print $1}' | cut -d'%' -f1)
  partition=$(echo $output | awk '{ print $2 }')
  if [ $usage -ge $THRESHOLD ]; then
    echo "WARNING: High disk usage on $partition ($usage%)"
  else
    echo "OK: $partition is at $usage% capacity"
  fi
done
echo "=========================================="
