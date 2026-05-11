#!/usr/bin/env bash
# arch-setup.sh — Post-install setup for Arch Linux
# Chapter 10: Arch Linux
set -euo pipefail

echo "=== Arch Linux Post-Install Setup ==="
sudo pacman -Syu --noconfirm
sudo pacman -S --needed --noconfirm base-devel curl wget git vim htop tree

echo ""
echo "── AUR Helper (yay) ──"
if ! command -v yay &>/dev/null; then
    echo "Installing yay..."
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay && makepkg -si --noconfirm
    rm -rf /tmp/yay
fi
yay --version
