#!/usr/bin/env bash
# ufw-setup.sh — Configure UFW for a typical server
# Chapter 36: Firewalls and Network Security
set -euo pipefail

echo "=== UFW Server Setup ==="
echo "This script shows the commands to configure UFW."
echo "Run with 'apply' argument to actually configure: $0 apply"
echo ""

COMMANDS=(
    "ufw default deny incoming"
    "ufw default allow outgoing"
    "ufw allow ssh"
    "ufw allow 80/tcp comment 'HTTP'"
    "ufw allow 443/tcp comment 'HTTPS'"
    "ufw logging on"
    "ufw enable"
)

if [[ "${1:-}" == "apply" ]]; then
    for cmd in "${COMMANDS[@]}"; do
        echo "Running: sudo $cmd"
        sudo $cmd
    done
    echo ""
    sudo ufw status verbose
else
    echo "Commands that would be run:"
    for cmd in "${COMMANDS[@]}"; do
        echo "  sudo $cmd"
    done
fi
