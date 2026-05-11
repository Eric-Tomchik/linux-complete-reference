#!/usr/bin/env bash
# redirection-demo.sh — Demonstrate I/O redirection and pipes
# Chapter 19: The Command Line Interface
set -euo pipefail

DEMO_DIR="/tmp/redirect-lab"
rm -rf "$DEMO_DIR"
mkdir -p "$DEMO_DIR"
cd "$DEMO_DIR"

echo "=== I/O Redirection Demo ==="

# stdout redirection
echo "stdout → file (overwrite)" > file1.txt
echo "stdout → file (append)" >> file1.txt
cat file1.txt
echo ""

# stderr redirection
echo "── stderr redirection ──"
ls /nonexistent 2> errors.txt
echo "Errors captured in errors.txt:"
cat errors.txt
echo ""

# Redirect both stdout and stderr
echo "── Redirect both streams ──"
ls / /nonexistent > all-output.txt 2>&1
echo "Combined output:"
cat all-output.txt
echo ""

# Pipes
echo "── Pipes ──"
echo "Users logged in: $(who | wc -l)"
echo "Largest dirs in /usr:"
du -sh /usr/*/ 2>/dev/null | sort -rh | head -5
echo ""

# Here document
echo "── Here Document ──"
cat << 'HEREDOC'
This is a here document.
Variables like $HOME are NOT expanded (single-quoted delimiter).
HEREDOC
echo ""

cat << HEREDOC
This is a here document.
Variables like $HOME ARE expanded (unquoted delimiter).
HEREDOC
