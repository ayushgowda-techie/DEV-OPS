# Project 02 — Incident Health Snapshot

## Overview

A Linux-based incident monitoring project that captures system health information into a single report using Bash scripting.

The report helps on-call engineers investigate server performance before making changes to the system.

## Technologies Used

- Linux (Ubuntu)
- AWS EC2
- Bash Scripting
- Linux System Monitoring
- Git and GitHub

## Project Structure

```text
Project-02-Incident-Health-Snapshot/
├── README.md
├── setup.sh
└── health-check.sh
```

## Monitoring Commands

| Command | Purpose |
|---|---|
| uptime | System uptime and load average |
| free -h | Memory utilization |
| top -b -n 1 | Running process snapshot |
| df -h | Filesystem disk usage |
| du -h --max-depth=1 /var | Directory disk consumption |
| sort -hr | Sort sizes in descending order |
| ss -tuln | Listening TCP and UDP sockets |

## Execution

### 1. Prepare the sample environment

Run on a dedicated practice server:

```bash
sudo bash setup.sh
```

### 2. Generate the health report

```bash
sudo bash health-check.sh
```

### 3. View the generated report

```bash
sudo cat /root/health-report.txt
```

## Expected Results

The generated report contains:

- Capture timestamp
- System uptime and load average
- Memory utilization
- Running processes
- Filesystem disk usage
- Largest directories under /var
- Listening network ports

## Key Learnings

- Linux system monitoring
- Incident investigation
- Process management
- Memory and disk utilization
- Network socket monitoring
- Bash scripting
- Output redirection and pipelines

## Security Considerations

The generated health report is stored locally and is not uploaded to GitHub because it may contain sensitive server information.

## Author

**Ayush Gowda**

DevOps Learning Journey — Project 02
