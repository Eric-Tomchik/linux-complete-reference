#!/usr/bin/env bash
# check-hardware.sh — Pre-installation hardware compatibility check
# Chapter 5: Preparing for Installation
set -euo pipefail

echo "=== Pre-Installation Hardware Check ==="
echo ""

echo "── CPU ──"
lscpu | grep -E "^(Architecture|CPU\(s\)|Model name|Flags)" | head -4
echo "64-bit support: $(grep -q ' lm ' /proc/cpuinfo && echo 'YES' || echo 'NO')"
echo ""

echo "── Memory ──"
free -h | grep Mem
TOTAL_KB=$(grep MemTotal /proc/meminfo | awk '{print $2}')
if (( TOTAL_KB >= 2097152 )); then
    echo "✓ Meets minimum 2GB requirement"
else
    echo "✗ Less than 2GB — may struggle with desktop environments"
fi
echo ""

echo "── Storage ──"
lsblk -d -o NAME,SIZE,TYPE,MODEL | grep disk
echo ""

echo "── UEFI or Legacy BIOS ──"
if [[ -d /sys/firmware/efi ]]; then
    echo "Boot mode: UEFI"
    echo "Secure Boot: $(mokutil --sb-state 2>/dev/null || echo 'unknown')"
else
    echo "Boot mode: Legacy BIOS"
fi
echo ""

echo "── Network Adapters ──"
ip link show | grep -E "^[0-9]+" | awk -F: '{print $2}' | tr -d ' '
echo ""

echo "── Graphics ──"
lspci 2>/dev/null | grep -i vga || echo "lspci not available"
