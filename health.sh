#!/bin/bash
echo "Health Report: $(date)"
echo "---Disk---"
df -h /
echo "---Memory---"
free -h

echo "___Status___"
usage=$(df / --output=pcent | tail -1 | tr -dc '0-9')
if [ $usage -gt 80 ]; then
     echo "Warning: Disk ${usage}% full"
else
     echo "Ok: Disk ${usage}% used"
fi

mem=$(free | awk '/Mem:/ {printf "%d",$3/$2*100}')
if [ $mem -gt 80 ]; then
   echo "WARNING: Memory ${mem}% used"
else
   echo "OK: Memory ${mem}% used"
fi

echo "___ Log Errors ___"
cd "$(dirname "$0")"
if [ -f app.log ]; then
   errors=$(grep -c ERROR app.log)
   echo "Error count: $errors"
else
   echo "app.log not found"
fi


