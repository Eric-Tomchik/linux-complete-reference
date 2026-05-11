#!/usr/bin/env bash
# process-explorer.sh — Explore running processes in detail
# Chapter 25: Process Management
set -euo pipefail

echo "=== Process Explorer ==="
echo ""

echo "── System Overview ──"
echo "Total processes: $(ps aux | wc -l)"
echo "Running:  $(ps aux | awk '$8 ~ /^R/ {c++} END {print c+0}')"
echo "Sleeping: $(ps aux | awk '$8 ~ /^S/ {c++} END {print c+0}')"
echo "Zombie:   $(ps aux | awk '$8 ~ /^Z/ {c++} END {print c+0}')"
echo ""

echo "── Process Tree (top-level) ──"
pstree -p | head -30
echo ""

echo "── Top CPU Consumers ──"
printf "%-7s %-10s %5s %5s %s\n" "PID" "USER" "%CPU" "%MEM" "COMMAND"
ps aux --sort=-%cpu | awk 'NR>1 && NR<=11 {printf "%-7s %-10s %5s %5s %s\n", $2, $1, $3, $4, $11}'
echo ""

echo "── Signals Quick Reference ──"
echo "  SIGHUP  (1)  — Hangup / reload config"
echo "  SIGINT  (2)  — Interrupt (Ctrl+C)"
echo "  SIGKILL (9)  — Force kill (cannot be caught)"
echo "  SIGTERM (15) — Graceful termination"
echo "  SIGSTOP (19) — Pause process"
echo "  SIGCONT (18) — Resume paused process"
