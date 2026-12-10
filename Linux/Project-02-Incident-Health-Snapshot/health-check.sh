#!/bin/bash

echo "===== INCIDENT HEALTH REPORT =====" > /root/health-report.txt
date >> /root/health-report.txt

echo "===== UPTIME AND LOAD =====" >> /root/health-report.txt
uptime >> /root/health-report.txt

echo "===== MEMORY SUMMARY =====" >> /root/health-report.txt
free -h >> /root/health-report.txt

echo "===== RUNNING PROCESSES =====" >> /root/health-report.txt
top -b -n 1 >> /root/health-report.txt

echo "===== DISK USAGE =====" >> /root/health-report.txt
df -h >> /root/health-report.txt

echo "===== LARGEST FOLDERS =====" >> /root/health-report.txt
du -h --max-depth=1 /var | sort -hr >> /root/health-report.txt

echo "===== LISTENING PORTS =====" >> /root/health-report.txt
ss -tuln >> /root/health-report.txt

echo "Health report generated successfully"
