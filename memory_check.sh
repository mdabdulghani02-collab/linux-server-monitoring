#!/bin/bash

total=$(free -m | awk '/^Mem:/ {print $2}')
used=$(free -m | awk '/^Mem:/{print $3}')
available=$(free -m | awk '/^Mem:/ {print $7}')


echo "==== MEMORY MONITORING ===="
echo "Total Memory: $total MB"
echo "Used Memory: $used MB"
echo "Available Memory: $available MB"

usage=$((used * 100 / total))

echo "Memory Usage: $usage%"

if [ "$usage" -gr 80 ];
then 
    echo "WRANING: Memory usage is high!"
else 
    echo "Memory usage is normal."
fi
