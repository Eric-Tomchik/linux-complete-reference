#!/usr/bin/env bash
# disk-report.sh — Generate a disk usage report
# Chapter 20: Essential Linux Commands
set -euo pipefail

echo "=== Disk Usage Report ==="
echo "Generated: $(date)"
echo ""

echo "── Filesystem Usage ──"
df -hT | grep -v tmpfs | grep -v devtmpfs
echo ""

echo "── Largest Directories in / ──"
sudo du -sh /* 2>/dev/null | sort -rh | head -10
echo ""

echo "── Inode Usage ──"
df -i | grep -v tmpfs | head -10
