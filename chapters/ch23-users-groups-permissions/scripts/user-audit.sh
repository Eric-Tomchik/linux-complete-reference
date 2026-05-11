#!/usr/bin/env bash
# user-audit.sh — Audit users and groups on the system
# Chapter 23: Users, Groups, and Permissions
set -euo pipefail

echo "=== User and Group Audit ==="
echo ""

echo "── System Users (UID < 1000) ──"
awk -F: '$3 < 1000 {printf "%-20s UID=%-6s Shell=%s\n", $1, $3, $7}' /etc/passwd | head -15
echo "  ... ($(awk -F: '$3 < 1000' /etc/passwd | wc -l) total)"
echo ""

echo "── Regular Users (UID >= 1000) ──"
awk -F: '$3 >= 1000 && $3 < 65534 {printf "%-20s UID=%-6s Home=%-20s Shell=%s\n", $1, $3, $6, $7}' /etc/passwd
echo ""

echo "── Users with Login Shell ──"
grep -v '/nologin\|/false' /etc/passwd | awk -F: '{printf "%-20s %s\n", $1, $7}'
echo ""

echo "── sudo/wheel Group Members ──"
getent group sudo 2>/dev/null || getent group wheel 2>/dev/null || echo "No sudo/wheel group found"
echo ""

echo "── Users with Empty Passwords ──"
if [[ -r /etc/shadow ]]; then
    sudo awk -F: '$2 == "" {print $1}' /etc/shadow 2>/dev/null || echo "Cannot read /etc/shadow (need root)"
else
    echo "Cannot read /etc/shadow (need root)"
fi
