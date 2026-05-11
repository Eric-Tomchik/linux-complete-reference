#!/usr/bin/env bash
# fedora-setup.sh — Post-install setup for Fedora
# Chapter 8: Fedora
set -euo pipefail

echo "=== Fedora Post-Install Setup ==="
sudo dnf upgrade -y
sudo dnf install -y @development-tools curl wget git vim htop tree
echo "Fedora version: $(cat /etc/fedora-release)"
echo "DNF repos:"
dnf repolist
