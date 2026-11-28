
#!/bin/bash

# Author: Zishan Zaffar
# Project: Developer Ecosystem Portfolio
# Purpose: Display Linux system information

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Name: Zishan Zaffar"
echo "Roll Number: 2601010134"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION"
echo "----------------------------------"
lscpu | grep -E 'Model name|CPU\(s\):' | head -2
 
echo ""
echo "MEMORY INFORMATION"
echo "----------------------------------"
free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "TOP 3 CPU-CONSUMING PROCESSES"
echo "----------------------------------"
ps aux --sort=-%cpu | head -4

echo ""
echo "=================================="
echo "       END OF REPORT"
echo "=================================="
 