#!/usr/bin/env bash
# Objective 1: System Health Monitoring
CPU_THRESHOLD=${CPU_THRESHOLD:-80}
MEM_THRESHOLD=${MEM_THRESHOLD:-80}
DISK_THRESHOLD=${DISK_THRESHOLD:-80}
PROCESS_THRESHOLD=${PROCESS_THRESHOLD:-300}
LOG_FILE=${LOG_FILE:-system-health.log}
timestamp=$(date '+%Y-%m-%d %H:%M:%S')
cpu=$(top -bn1 | awk '/Cpu\(s\)/ {print 100-$8}' | cut -d. -f1)
mem=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
disk=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')
procs=$(ps aux --no-headers | wc -l)
{
echo "[$timestamp] CPU=${cpu}% MEM=${mem}% DISK=${disk}% PROCESSES=$procs"
[ "$cpu" -gt "$CPU_THRESHOLD" ] && echo "ALERT: CPU above ${CPU_THRESHOLD}%"
[ "$mem" -gt "$MEM_THRESHOLD" ] && echo "ALERT: Memory above ${MEM_THRESHOLD}%"
[ "$disk" -gt "$DISK_THRESHOLD" ] && echo "ALERT: Disk above ${DISK_THRESHOLD}%"
[ "$procs" -gt "$PROCESS_THRESHOLD" ] && echo "ALERT: Processes above ${PROCESS_THRESHOLD}"
} | tee -a "$LOG_FILE"
