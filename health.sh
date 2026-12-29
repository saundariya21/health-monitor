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




