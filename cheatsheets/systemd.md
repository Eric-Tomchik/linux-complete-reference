# systemd & journalctl Cheatsheet

## Service Management (systemctl)
| Command | Description |
|---------|-------------|
| `systemctl start svc` | Start a service |
| `systemctl stop svc` | Stop a service |
| `systemctl restart svc` | Restart a service |
| `systemctl reload svc` | Reload configuration |
| `systemctl enable svc` | Enable at boot |
| `systemctl disable svc` | Disable at boot |
| `systemctl status svc` | Show status |
| `systemctl is-active svc` | Check if running |
| `systemctl is-enabled svc` | Check if enabled |
| `systemctl mask svc` | Completely disable (prevent start) |
| `systemctl unmask svc` | Remove mask |

## Listing Units
| Command | Description |
|---------|-------------|
| `systemctl list-units` | All active units |
| `systemctl list-units --type=service` | Active services |
| `systemctl list-units --failed` | Failed units |
| `systemctl list-unit-files` | All unit files |
| `systemctl list-timers` | Active timers |

## System Targets
| Command | Description |
|---------|-------------|
| `systemctl get-default` | Current default target |
| `systemctl set-default graphical.target` | Set GUI boot |
| `systemctl set-default multi-user.target` | Set CLI boot |
| `systemctl isolate rescue.target` | Enter rescue mode |
| `systemctl isolate emergency.target` | Enter emergency mode |

## Unit File Locations
| Path | Purpose |
|------|---------|
| `/usr/lib/systemd/system/` | Package-installed units |
| `/etc/systemd/system/` | Admin-created overrides |
| `/run/systemd/system/` | Runtime units |

## Journal (journalctl)
| Command | Description |
|---------|-------------|
| `journalctl` | All logs |
| `journalctl -u svc` | Logs for a service |
| `journalctl -u svc -f` | Follow live logs |
| `journalctl -b` | Logs since boot |
| `journalctl -b -1` | Logs from previous boot |
| `journalctl --since "1 hour ago"` | Recent logs |
| `journalctl --since "2024-01-01"` | Since date |
| `journalctl -p err` | Errors only |
| `journalctl -p warning` | Warnings and above |
| `journalctl --disk-usage` | Journal disk usage |
| `journalctl --vacuum-size=500M` | Trim to 500MB |
| `journalctl -k` | Kernel messages only |
| `journalctl -n 50` | Last 50 entries |

## Boot Analysis
| Command | Description |
|---------|-------------|
| `systemd-analyze` | Total boot time |
| `systemd-analyze blame` | Service startup times |
| `systemd-analyze critical-chain` | Critical path |
| `systemd-analyze plot > boot.svg` | Visual boot chart |

## Timers (Cron Replacement)
```ini
# /etc/systemd/system/backup.timer
[Unit]
Description=Daily backup timer

[Timer]
OnCalendar=daily
Persistent=true

[Install]
WantedBy=timers.target
```
