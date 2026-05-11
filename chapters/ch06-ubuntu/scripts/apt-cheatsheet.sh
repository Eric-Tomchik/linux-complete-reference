#!/usr/bin/env bash
# apt-cheatsheet.sh — Common APT package management operations
# Chapter 6: Ubuntu
set -euo pipefail

echo "=== APT Package Management Quick Reference ==="
echo ""
echo "── Search & Info ──"
echo "  apt search <package>        # Search for packages"
echo "  apt show <package>          # Show package details"
echo "  apt list --installed        # List installed packages"
echo "  dpkg -L <package>           # List files in a package"
echo ""
echo "── Install & Remove ──"
echo "  sudo apt install <package>  # Install a package"
echo "  sudo apt remove <package>   # Remove (keep configs)"
echo "  sudo apt purge <package>    # Remove + delete configs"
echo "  sudo apt autoremove         # Remove orphan dependencies"
echo ""
echo "── Update & Upgrade ──"
echo "  sudo apt update             # Refresh package lists"
echo "  sudo apt upgrade            # Upgrade all packages"
echo "  sudo apt full-upgrade       # Upgrade + handle dependencies"
echo "  sudo do-release-upgrade     # Upgrade Ubuntu release"
echo ""
echo "── Current System ──"
echo "Installed packages: $(dpkg --get-selections | wc -l)"
echo "Upgradable: $(apt list --upgradable 2>/dev/null | tail -n +2 | wc -l)"
