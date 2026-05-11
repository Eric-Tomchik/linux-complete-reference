#!/usr/bin/env bash
# ubuntu-setup.sh — Post-install setup for a fresh Ubuntu system
# Chapter 6: Ubuntu
set -euo pipefail

echo "=== Ubuntu Post-Install Setup ==="

# Update system
echo "[1/5] Updating package lists..."
sudo apt update

echo "[2/5] Upgrading installed packages..."
sudo apt upgrade -y

echo "[3/5] Installing essential packages..."
sudo apt install -y \
    build-essential \
    curl \
    wget \
    git \
    vim \
    htop \
    tree \
    net-tools \
    unzip \
    software-properties-common

echo "[4/5] Removing unnecessary packages..."
sudo apt autoremove -y

echo "[5/5] Checking Ubuntu Pro status..."
pro status 2>/dev/null || echo "Ubuntu Pro not enabled"

echo ""
echo "✓ Ubuntu setup complete!"
echo "Kernel: $(uname -r)"
echo "Release: $(lsb_release -ds)"
