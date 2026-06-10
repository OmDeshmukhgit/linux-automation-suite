#!/bin/bash
# Advanced Linux User Management + Backup Automation

LOGFILE="/var/log/user_mgmt.log"
BACKUP_DIR="/backup"

function log_action {
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> $LOGFILE
}

function notify_email {
  SUBJECT="Linux Automation Alert"
  source "$(dirname "$0")/config.env"
  export REPORT_EMAIL
  TO="$REPORT_EMAIL"

  BODY="$1"
  echo "$BODY" | mail -s "$SUBJECT" $TO
}

case $1 in
  adduser)
    if id "$2" &>/dev/null; then
      echo "User $2 already exists"
      log_action "Attempted to add existing user $2"
      notify_email "Attempted to add existing user $2"
    else
      sudo useradd -m -s /bin/bash "$2" && \
      log_action "User $2 added with home directory" && \
      notify_email "User $2 added successfully with home directory"
    fi
    ;;
  deluser)
    sudo userdel -r "$2" && \
    log_action "User $2 deleted (home removed)" && \
    notify_email "User $2 deleted successfully"
    ;;
  backup)
    if [ ! -d "/home/$2" ]; then
      echo "Home directory for $2 not found, creating..."
      sudo mkdir -p "/home/$2"
      sudo chown "$2:$2" "/home/$2"
      log_action "Home directory created for $2"
    fi
    mkdir -p "$BACKUP_DIR"
    tar -czvf "$BACKUP_DIR/${2}_backup_$(date +%F).tar.gz" "/home/$2" && \
    log_action "Backup created for $2" && \
    notify_email "Backup created for $2"
    ;;
  multibackup)
    for server in $(cat servers.txt); do
      ssh "$server" "tar -czvf /backup/${USER}_backup_$(date +%F).tar.gz /home/$USER"
      log_action "Backup triggered on $server"
      notify_email "Backup triggered on $server"
    done
    ;;
  *)
    echo "Usage: $0 {adduser|deluser|backup|multibackup} <username>"
    ;;
esac
