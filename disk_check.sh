#!/bin/bash

usage=$(df -h / | tail -1 | awk '{print $5}' | tr -d '%')

echo "====== DISK MONITORING ======"
echo "Current disk usage: $usage%"

if [ "$usage" -ge 80 ]
then 
   echo "WARNING: Disk usage is high!"
else 
    echo "Disk usgae is normal."
fi

