# Project 01 — Automated Log Cleanup

## Overview

A Linux automation project that removes old application logs using Bash scripting and schedules daily cleanup using Cron.

## Objectives

- Automate rotated log removal.
- Preserve active application logs.
- Maintain cleanup execution history.
- Reduce manual server maintenance.

## Technologies Used

- Linux (Ubuntu)
- Bash Scripting
- Cron
- AWS EC2
- Git and GitHub

## Project Structure

```text
Project-01-Automated-Log-Cleanup/
├── README.md
├── setup.sh
├── cleanup.sh
└── crontab.txt
```

## Installation and Execution

### 1. Prepare the sample environment

Run the setup script on a dedicated practice server:

```bash
sudo bash setup.sh
```

### 2. Test the cleanup script

```bash
sudo bash cleanup.sh
```

### 3. Install the cleanup script

```bash
sudo mkdir -p /root/bin
sudo cp cleanup.sh /root/bin/cleanup.sh
sudo chmod +x /root/bin/cleanup.sh
```

### 4. Configure Cron

```bash
sudo crontab -e
```

Add the following entry:

```bash
0 0 * * * /root/bin/cleanup.sh >> /var/log/escbash-app/cleanup.log 2>&1
```

The script runs every day at midnight according to the server's timezone.

## Expected Results

- Files ending in `.old` are removed.
- Active application logs remain unchanged.
- Cleanup timestamps are appended to `cleanup.log` during scheduled execution.

## Verification

```bash
ls -l /var/log/escbash-app/
cat /var/log/escbash-app/cleanup.log
sudo crontab -l
```

## Key Learnings

- Bash scripting and automation
- Linux file permissions
- Wildcard pattern matching
- Standard output and error redirection
- Cron job scheduling
- Linux service management
- Troubleshooting and script verification

## Author

**Ayush Gowda**

DevOps Learning Journey — Project 01
