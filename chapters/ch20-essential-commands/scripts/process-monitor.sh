#!/usr/bin/env bash
# process-monitor.sh — Quick process overview
# Chapter 20: Essential Linux Commands
set -euo pipefail

echo "=== Process Monitor ==="
echo "Total processes: $(ps aux | wc -l)"
echo "Running: $(ps aux | awk '$8 ~ /R/ {count++} END {print count+0}')"
echo ""

echo "── Top 10 by CPU ──"
printf "%-8s %-6s %-6s %s\n" "USER" "%CPU" "%MEM" "COMMAND"
ps aux --sort=-%cpu | awk 'NR>1 && NR<=11 {printf "%-8s %-6s %-6s %s\n", $1, $3, $4, $11}'
echo ""

echo "── Top 10 by Memory ──"
printf "%-8s %-6s %-6s %s\n" "USER" "%MEM" "RSS" "COMMAND"
ps aux --sort=-%mem | awk 'NR>1 && NR<=11 {printf "%-8s %-6s %-6s %s\n", $1, $4, $6, $11}'
