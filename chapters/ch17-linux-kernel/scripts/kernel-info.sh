#!/usr/bin/env bash
# kernel-info.sh — Display detailed kernel information
# Chapter 17: The Linux Kernel
set -euo pipefail

echo "=== Linux Kernel Information ==="
echo ""
echo "Version:          $(uname -r)"
echo "Full version:     $(uname -v)"
echo "Architecture:     $(uname -m)"
echo "Kernel type:      $(uname -s)"
echo ""

echo "── Loaded Modules (top 20 by size) ──"
lsmod | sort -k2 -rn | head -20
echo ""

echo "── Kernel Parameters ──"
echo "Hostname:         $(sysctl -n kernel.hostname)"
echo "OS Type:          $(sysctl -n kernel.ostype)"
echo "Max PIDs:         $(sysctl -n kernel.pid_max)"
echo "Swappiness:       $(sysctl -n vm.swappiness)"
echo "IP Forwarding:    $(sysctl -n net.ipv4.ip_forward)"
echo ""

echo "── Kernel Command Line ──"
cat /proc/cmdline
