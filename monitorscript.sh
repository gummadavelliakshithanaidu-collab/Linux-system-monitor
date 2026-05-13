#!/bin/bash

echo " SYSTEM MONITOR "

echo "----------------"
echo "user:"
whoami

echo "----------------"
echo "date & time"
echo "$(date)"

echo "-----------------"
echo "uptime:"
uptime

echo "------------------"
echo "memory usage:"
free -h

echo "-------------------"
echo "disk usage:"
df -h

echo "-------------------"
echo "top 5 processes:"
ps -eo pid,comm,%cpu --sort=-%cpu|head -6

echo "-------------------"
{
     echo " SYSTEM REPORT "
     date
     whoami
     uptime
     free -h
     df -h 
     ps -eo pid,comm,%cpu --sort=-%cpu|head -6
} > system_report.log

echo "report saved to system_report.log"

