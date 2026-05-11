#!/usr/bin/env bash
# storage-report.sh — Comprehensive storage overview
# Chapter 28: Storage Management and LVM
set -euo pipefail

echo "=== Storage Report ==="
echo "Generated: $(date)"
echo ""

echo "── Block Devices ──"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,MODEL
echo ""

echo "── Filesystem Usage ──"
df -hT | grep -v tmpfs | grep -v devtmpfs
echo ""

echo "── LVM Status ──"
if command -v pvs &>/dev/null; then
    echo "Physical Volumes:"
    sudo pvs 2>/dev/null || echo "  (need root or no PVs)"
    echo "Volume Groups:"
    sudo vgs 2>/dev/null || echo "  (need root or no VGs)"
    echo "Logical Volumes:"
    sudo lvs 2>/dev/null || echo "  (need root or no LVs)"
else
    echo "  LVM tools not installed (sudo apt install lvm2)"
fi
echo ""

echo "── RAID Status ──"
if [[ -f /proc/mdstat ]]; then
    cat /proc/mdstat
else
    echo "  No software RAID configured"
fi
echo ""

echo "── Swap ──"
swapon --show 2>/dev/null || free -h | grep Swap
