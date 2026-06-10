#!/bin/bash
# Master Wrapper Script with Menu + Auto Setup

LOGFILE="/var/log/user_mgmt.log"
BACKUP_DIR="/backup"

# Auto setup
if [ ! -f "$LOGFILE" ]; then
  sudo touch $LOGFILE
  sudo chmod 666 $LOGFILE
  echo "Log file created at $LOGFILE"
fi

if [ ! -d "$BACKUP_DIR" ]; then
  sudo mkdir -p $BACKUP_DIR
  sudo chmod 777 $BACKUP_DIR
  echo "Backup directory created at $BACKUP_DIR"
fi

# Menu loop
while true; do
  echo "==============================="
  echo "   Linux Automation Suite Menu "
  echo "==============================="
  echo "1) Add User"
  echo "2) Delete User"
  echo "3) Backup User Home"
  echo "4) Multi-Server Backup"
  echo "5) System Monitoring Report"
  echo "6) View Logs"
  echo "7) Exit"
  echo "==============================="
  read -p "Choose an option [1-7]: " choice

  case $choice in
    1) read -p "Enter username to add: " uname; ./user_mgmt_backup.sh adduser $uname ;;
    2) read -p "Enter username to delete: " uname; ./user_mgmt_backup.sh deluser $uname ;;
    3) read -p "Enter username to backup: " uname; ./user_mgmt_backup.sh backup $uname ;;
    4) read -p "Enter username for multi-server backup: " uname; ./user_mgmt_backup.sh multibackup $uname ;;
    5) ./system_monitor.sh ;;
    6) echo "---- Log File ----"; tail -n 20 $LOGFILE ;;
    7) echo "Exiting..."; break ;;
    *) echo "Invalid option, try again." ;;
  esac
done
