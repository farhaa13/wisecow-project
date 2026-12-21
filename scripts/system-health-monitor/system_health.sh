#!/bin/bash

# System Health Monitoring Script

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

LOG_FILE="$HOME/system_health.log"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

echo "===================================="
echo "       SYSTEM HEALTH MONITOR"
echo "===================================="

# CPU Usage
CPU_USAGE=$(top -bn1 | grep -m1 '%Cpu' | awk '{print 100 - $8}')
CPU_USAGE=$(printf "%.0f" "${CPU_USAGE:-0}")

echo "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    log_message "ALERT: High CPU usage"
fi

# Memory Usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    log_message "ALERT: High memory usage"
fi

# Disk Usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    log_message "ALERT: High disk usage"
fi

# Running Processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes: $PROCESS_COUNT"

echo ""
echo "Top 5 CPU-consuming processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -6

log_message "System health check completed"

echo "Log file: $LOG_FILE"
