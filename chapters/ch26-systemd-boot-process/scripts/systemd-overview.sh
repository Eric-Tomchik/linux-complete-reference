#!/usr/bin/env bash
# systemd-overview.sh — Systemd system overview
# Chapter 26: Systemd and the Boot Process
set -euo pipefail

echo "=== Systemd Overview ==="
echo ""

echo "── Boot Time ──"
systemd-analyze 2>/dev/null || echo "systemd-analyze not available"
echo ""

echo "── Failed Units ──"
systemctl --failed 2>/dev/null || true
echo ""

echo "── Running Services ──"
systemctl list-units --type=service --state=running 2>/dev/null | head -20
echo ""

echo "── Enabled Services ──"
systemctl list-unit-files --type=service --state=enabled 2>/dev/null | head -20
echo ""

echo "── Boot Targets ──"
echo "Default target: $(systemctl get-default 2>/dev/null || echo unknown)"
echo ""

echo "── Recent Journal Entries ──"
journalctl -n 10 --no-pager 2>/dev/null || echo "journalctl not available"
