#!/usr/bin/env bash
# module-explorer.sh — Explore kernel modules
# Chapter 17: The Linux Kernel
set -euo pipefail

echo "=== Kernel Module Explorer ==="
echo ""
echo "Total loaded modules: $(lsmod | tail -n +2 | wc -l)"
echo ""

echo "── Top 10 Modules by Size ──"
printf "%-30s %10s %s\n" "MODULE" "SIZE" "USED_BY"
lsmod | tail -n +2 | sort -k2 -rn | head -10 | \
while read -r mod size used rest; do
    printf "%-30s %10s %s\n" "$mod" "$size" "${rest:-none}"
done
echo ""

if [[ $# -ge 1 ]]; then
    MODULE="$1"
    echo "── Module Info: $MODULE ──"
    modinfo "$MODULE" 2>/dev/null || echo "Module '$MODULE' not found"
else
    echo "Tip: Run '$0 <module_name>' for detailed module info"
    echo "Example: $0 $(lsmod | awk 'NR==2 {print $1}')"
fi
