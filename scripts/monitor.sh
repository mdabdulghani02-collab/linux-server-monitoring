#!/bin/bash

# Linux Server Health Monitoring Project

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
REPORT="$BASE_DIR/reports/server_health.log"

mkdir -p "$BASE_DIR/reports"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

#
# CPU Monitoring
CPU=$(vmstat 1 2 | awk 'END {printf "%.2f", 100-$15}')

# RAM Monitoring
RAM=$(free | awk '/Mem:/ {printf "%.2f", $3/$2*100}')

# Disk MOnitoring
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

# System Uptime
UPTIME=$(uptime -p)

# Generate Report
{
    echo "=================================="
    echo "LINUX SERVER HEALTH REPORT"
    echo "Date: $DATE"
    echo "CPU Usage: $CPU%"
    echo "RAM Usage: $RAM%"
    echo "Disk Usage: $DISK%"
    echo "Uptime: $UPTIME"
    echo "=================================="
} | tee -a "$REPORT"

# CPU Alert
if awk -v x="$CPU" 'BEGIN {exit !(x > 80)}'; then
   echo "WARNING: High CPU usage!"
fi 

# RAM Alert
if awk -v x="$RAM" 'BEGIN {exit !(x > 80)}'; then
    echo "WARNING: High CPU usage!"
fi


# RAM Alert 
if awk -v x="$RAM" 'BEGIN {exit ! (x > 80)}'; then
   echo "WARNING: High RAM usage!"
fi

# DISK Alert
if [[ "$DISK" =~ ^[0-9]+$ ]] && (( DISK > 80 )); then
    echo "WARNING: High Disk usage!"

fi

echo "Monitoring completed successfully."
