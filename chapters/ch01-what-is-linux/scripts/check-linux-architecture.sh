#!/usr/bin/env bash
# check-linux-architecture.sh — Explore the layers of Linux architecture
# Chapter 1: What Is Linux?
set -euo pipefail

echo "=== Linux Architecture Layers ==="
echo ""
echo "── Hardware ──"
lscpu | grep -E "^(Architecture|CPU\(s\)|Model name)"
echo ""

echo "── Kernel ──"
echo "Version:  $(uname -r)"
echo "Modules loaded: $(lsmod | wc -l)"
echo ""

echo "── System Libraries ──"
echo "glibc version: $(ldd --version | head -1)"
echo ""

echo "── Shell ──"
echo "Current shell: $SHELL"
echo "Available shells:"
cat /etc/shells
echo ""

echo "── Running Processes ──"
echo "Total processes: $(ps aux | wc -l)"
echo "Top 5 by memory:"
ps aux --sort=-%mem | head -6
