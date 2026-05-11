#!/usr/bin/env bash
# shell-comparison.sh — Compare available shells on the system
# Chapter 21: The Shell: Bash, Zsh, and Beyond
set -euo pipefail

echo "=== Shell Comparison ==="
echo ""
echo "Current shell: $SHELL"
echo "Available shells:"
cat /etc/shells
echo ""

echo "── Bash Version ──"
bash --version | head -1

echo ""
echo "── Zsh Version ──"
zsh --version 2>/dev/null || echo "Zsh not installed (install: sudo apt install zsh)"

echo ""
echo "── Fish Version ──"
fish --version 2>/dev/null || echo "Fish not installed (install: sudo apt install fish)"
