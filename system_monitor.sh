#!/bin/bash
# System Monitoring Script (Professional Edition)

LOGFILE="$HOME/system_monitor.log"
if [ ! -f "$LOGFILE" ]; then
  touch $LOGFILE
  chmod 666 $LOGFILE
  echo "Log file created at $LOGFILE"
fi

function log_action {
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> $LOGFILE
}

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
MEM=$(free -m | awk '/Mem:/ {print $3 "/" $2 " MB"}')
DISK=$(df -h / | awk 'NR==2 {print $3 "/" $2 " used"}')
TOPPROC=$(ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6)
HOSTNAME=$(hostname)
DATE=$(date '+%A, %d %B %Y %H:%M:%S')

REPORT=$(cat <<EOF
──────────────────────────────────────────────
📊  Linux System Health Report
──────────────────────────────────────────────
🖥️  Hostname: $HOSTNAME
📅  Date: $DATE
──────────────────────────────────────────────
⚙️  CPU Usage: $CPU %
💾  Memory Usage: $MEM
🧱  Disk Usage: $DISK
──────────────────────────────────────────────
🔍  Top Processes:
PID     COMMAND         %CPU
$TOPPROC
──────────────────────────────────────────────
EOF
)

echo "$REPORT"
log_action "$REPORT"

# Email notification
SUBJECT="📊 Linux System Health Report - $HOSTNAME"
source "$(dirname "$0")/config.env"
export REPORT_EMAIL
TO="$REPORT_EMAIL"
echo "$REPORT" | mail -s "$SUBJECT" $TO
