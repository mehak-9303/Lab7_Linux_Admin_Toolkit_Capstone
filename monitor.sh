#!/bin/bash
# Linux System Administration Toolkit
# Module 1: System Monitoring
echo "=========================================="
echo "       SYSTEM MONITORING REPORT"
echo "=========================================="

echo ""
echo "Date and Time:"
date

echo ""
echo "System Uptime:"
uptime -p

echo ""
echo "CPU INFORMATION:"
echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo ""
echo "CPU Load Average:"
uptime | awk -F'load average:' '{print $2}'

echo ""
echo "MEMORY USAGE:"
free -h

echo ""
echo "DISK USAGE:"
df -h /

echo ""
echo "TOP 5 PROCESSES:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6

echo ""
echo "=========================================="
echo "Monitoring Report Completed Successfully"
echo "=========================================="
