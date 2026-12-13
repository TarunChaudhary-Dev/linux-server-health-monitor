# Linux Server Health Monitor

A lightweight Bash automation script to monitor Ubuntu server health metrics and verify live Nginx service availability.

## Features
- Logs timestamped **CPU Load & Uptime** (`uptime`)
- Tracks **RAM & Swap** usage (`free -h`)
- Monitors **Disk Storage** (`df -h`)
- Runs automated **Nginx HTTP Health Checks** (`curl`) and triggers `UP (200)` / `DOWN` alerts
- Dual output to terminal & `health.log` via `tee -a`

## Usage
```bash
chmod +x monitor.sh
./monitor.sh
```

