#!/bin/bash
# monitor_metrics.sh - Logs system performance data
LOG="/var/log/system_monitor.log"
TS=$(date "+%F %T")

{
  echo "===== System Snapshot: $TS ====="
  echo "--- UPTIME ---"
  uptime
  echo "--- TOP 10 CPU PROCESSES ---"
  ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head
  echo "--- MEMORY USAGE ---"
  free -h
  echo "--- DISK USAGE (df -h) ---"
  df -h
  echo "--- TOP FOLDERS IN /var (du -sh) ---"
  du -sh /var/* 2>/dev/null | sort -hr | head -n 10
  echo "===================================="
  echo
} >> $LOG

