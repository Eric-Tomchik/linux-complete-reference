#!/usr/bin/env bash
# create-service.sh — Template for creating a systemd service
# Chapter 26: Systemd and the Boot Process
set -euo pipefail

SERVICE_NAME="${1:-myapp}"

cat << EOF
# /etc/systemd/system/${SERVICE_NAME}.service
# Install: sudo cp this-file /etc/systemd/system/${SERVICE_NAME}.service
# Enable:  sudo systemctl enable ${SERVICE_NAME}
# Start:   sudo systemctl start ${SERVICE_NAME}
# Status:  sudo systemctl status ${SERVICE_NAME}
# Logs:    journalctl -u ${SERVICE_NAME} -f

[Unit]
Description=${SERVICE_NAME} Service
Documentation=https://example.com/docs
After=network.target
Wants=network-online.target

[Service]
Type=simple
User=${SERVICE_NAME}
Group=${SERVICE_NAME}
WorkingDirectory=/opt/${SERVICE_NAME}
ExecStart=/opt/${SERVICE_NAME}/bin/${SERVICE_NAME}
ExecReload=/bin/kill -HUP \$MAINPID
Restart=on-failure
RestartSec=5
StandardOutput=journal
StandardError=journal
SyslogIdentifier=${SERVICE_NAME}

# Security hardening
NoNewPrivileges=yes
ProtectSystem=strict
ProtectHome=yes
PrivateTmp=yes
ReadWritePaths=/var/lib/${SERVICE_NAME}

[Install]
WantedBy=multi-user.target
EOF
