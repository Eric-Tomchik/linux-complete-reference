#!/usr/bin/env bash
# cli-essentials.sh — Demonstrate essential CLI operations
# Chapter 19: The Command Line Interface
set -euo pipefail

DEMO_DIR="/tmp/cli-lab"
rm -rf "$DEMO_DIR"
mkdir -p "$DEMO_DIR"
cd "$DEMO_DIR"

echo "=== CLI Essentials Demo ==="
echo "Working in: $DEMO_DIR"
echo ""

echo "── Navigation ──"
pwd
mkdir -p projects/webapp/{src,tests,docs}
tree "$DEMO_DIR" 2>/dev/null || find . -type d | head -10

echo ""
echo "── File Operations ──"
echo "Hello, Linux!" > greeting.txt
cp greeting.txt greeting-backup.txt
mv greeting-backup.txt projects/
ls -la
echo ""

echo "── Viewing Files ──"
cat greeting.txt
echo ""

echo "── Redirection & Pipes ──"
echo "First line" > output.txt
echo "Second line" >> output.txt
cat output.txt | wc -l
echo "Lines in output.txt: $(wc -l < output.txt)"
echo ""

echo "── Finding Things ──"
find . -name "*.txt" -type f
echo ""
grep -r "Hello" . 2>/dev/null
echo ""

echo "── Command History Tip ──"
echo "  !!        — Repeat last command"
echo "  !$        — Last argument of previous command"
echo "  Ctrl+R    — Reverse search history"
echo "  history   — Show command history"

# Cleanup
echo ""
echo "Demo files in: $DEMO_DIR"
