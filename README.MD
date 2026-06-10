# Linux Automation Suite

A collection of Bash scripts for **user management, backups, and system monitoring**.  
Designed for DevOps interview prep and practical infrastructure automation.

## 📂 Project Structure
- `system_monitor.sh` → Monitors CPU, memory, disk, processes; logs + email alerts.
- `user_mgmt_backup.sh` → Automates user add/delete + backups; multi‑server support.
- `cron_jobs.md` → Example cron entries for automation.
- `logs/` → Sample log outputs.
- `docs/` → Documentation and screenshots.

## 🚀 Usage
```bash
# Add user with home directory
./user_mgmt_backup.sh adduser testuser

# Backup user home
./user_mgmt_backup.sh backup testuser

# Monitor system health
./system_monitor.sh

## ⚙️ Configuration
Create a `config.env` file
REPORT_EMAIL=your_email@example.com
