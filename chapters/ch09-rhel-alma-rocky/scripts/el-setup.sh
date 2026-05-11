#!/usr/bin/env bash
# el-setup.sh — Post-install setup for RHEL/AlmaLinux/Rocky Linux
# Chapter 9: RHEL, AlmaLinux, and Rocky Linux
set -euo pipefail

echo "=== Enterprise Linux Post-Install Setup ==="
echo "Release: $(cat /etc/redhat-release 2>/dev/null || cat /etc/os-release | grep PRETTY_NAME)"
sudo dnf upgrade -y
sudo dnf install -y epel-release
sudo dnf install -y @development curl wget git vim htop tree
echo ""
echo "Enabled repos:"
dnf repolist
