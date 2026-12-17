# Linux Server Administration & Automation Scripts

A collection of practical Bash shell scripts developed for **Red Hat Enterprise Linux (RHEL 8/9)** and **Ubuntu** server administration, system health monitoring, automated backups, and user management.

## 🛠️ Scripts Included

### 1. `disk_monitor.sh` – System Health & Disk Monitoring
- Monitors real-time disk partition usage (`df -h`), CPU load average (`uptime`), and memory consumption (`free -m`).
- Triggers automated warning alerts when any disk partition crosses the 80% threshold.

### 2. `backup.sh` – Automated Directory Backup & Cleanup
- Creates compressed `.tar.gz` archives of critical system configuration directories (`/etc`) with timestamps.
- Automatically cleans up backup archives older than 7 days using `find -mtime` to optimize storage space.

### 3. `user_setup.sh` – User & Group Provisioning
- Verifies root/sudo privileges before execution.
- Checks if the target group exists (creates it if missing) and provisions new Linux users with a home directory and Bash shell.

## 🚀 How to Run These Scripts

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd linux-admin-scripts
   ```

2. **Grant execute permissions:**
   ```bash
   chmod +x disk_monitor.sh backup.sh user_setup.sh
   ```

3. **Execute a script:**
   ```bash
   ./disk_monitor.sh
   # For user setup (requires root privileges):
   sudo ./user_setup.sh
   ```

4. **Automate using Cron (`crontab -e`):**
   ```bash
   # Run backup every day at midnight
   0 0 * * * /path/to/linux-admin-scripts/backup.sh
   ```

## 💻 Environment & Tools
- **Operating Systems:** Red Hat Enterprise Linux (RHEL 8/9), Ubuntu Server
- **Shell:** Bash (`#!/bin/bash`)
- **Core Utilities:** `cron`, `tar`, `df`, `awk`, `grep`, `find`, `useradd`

---
*Maintained by **Sukanya V S** | Connect on [LinkedIn](https://linkedin.com)*
