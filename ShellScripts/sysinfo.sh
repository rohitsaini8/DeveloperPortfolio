
#!/bin/bash
# Author: Rohit

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Rohit"
echo "Roll Number:2601730235"
echo "Date: $(date)"

echo ""
echo "----- CPU INFORMATION -----"

cpu_model=$(lscpu | awk -F: '/Model name/ {print $2; exit}')
cpu_cores=$(nproc)

echo "CPU Model:$cpu_model"
echo "CPU Cores: $cpu_cores"

echo ""
echo "----- MEMORY INFORMATION -----"

total_memory=$(free -h | awk '/^Mem:/ {print $2}')
used_memory=$(free -h | awk '/^Mem:/ {print $3}')

echo "Total Memory: $total_memory"
echo "Used Memory: $used_memory"

echo ""
echo "----- TOP 3 PROCESSES BY CPU -----"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "======================================"
echo "Report generated successfully."
