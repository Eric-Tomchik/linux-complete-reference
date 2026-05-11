#!/usr/bin/env bash
# debian-setup.sh — Post-install setup for Debian
# Chapter 7: Debian
set -euo pipefail

echo "=== Debian Post-Install Setup ==="
sudo apt update && sudo apt upgrade -y
sudo apt install -y build-essential curl wget git vim htop tree firmware-linux-nonfree
echo "Sources list:"
cat /etc/apt/sources.list
echo ""
echo "Branch: $(cat /etc/debian_version)"
