#!/usr/bin/env bash
# system-info.sh — Display key system information
# Chapter 1: What Is Linux?
set -euo pipefail

echo "=== System Information ==="
echo "Hostname:       $(hostname)"
echo "Kernel:         $(uname -r)"
echo "Architecture:   $(uname -m)"
echo "OS:             $(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d \")"
echo "Uptime:        $(uptime -p)"
echo "CPU:            $(lscpu | grep 'Model name' | sed 's/Model name: *//')"
echo "Memory:         $(free -h | awk '/Mem:/ {print $2}') total"
echo "Disk:           $(df -h / | awk 'NR==2 {print $2}') total on /"
echo "Shell:          $SHELL"
echo "User:           $(whoami)"
