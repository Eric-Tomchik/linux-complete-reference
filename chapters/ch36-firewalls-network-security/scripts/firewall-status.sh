#!/usr/bin/env bash
# firewall-status.sh — Check firewall status across different tools
# Chapter 36: Firewalls and Network Security
set -euo pipefail

echo "=== Firewall Status ==="
echo ""

echo "── nftables ──"
if command -v nft &>/dev/null; then
    sudo nft list ruleset 2>/dev/null | head -20 || echo "No nftables rules"
else
    echo "nft not installed"
fi
echo ""

echo "── iptables ──"
if command -v iptables &>/dev/null; then
    sudo iptables -L -n --line-numbers 2>/dev/null | head -20 || echo "Cannot read iptables"
else
    echo "iptables not installed"
fi
echo ""

echo "── ufw ──"
if command -v ufw &>/dev/null; then
    sudo ufw status verbose 2>/dev/null || echo "Cannot read ufw status"
else
    echo "ufw not installed"
fi
echo ""

echo "── firewalld ──"
if command -v firewall-cmd &>/dev/null; then
    sudo firewall-cmd --state 2>/dev/null || true
    sudo firewall-cmd --list-all 2>/dev/null || true
else
    echo "firewalld not installed"
fi
echo ""

echo "── Open Ports ──"
ss -tlnp 2>/dev/null | head -15
