#!/usr/bin/env bash
# bash-features.sh — Demonstrate useful Bash features
# Chapter 21: The Shell: Bash, Zsh, and Beyond
set -euo pipefail

echo "=== Bash Feature Showcase ==="

echo ""
echo "── Brace Expansion ──"
echo file{1..5}.txt
echo {a,b,c}-{1,2,3}
mkdir -p /tmp/bash-demo/{src,bin,lib,docs}
echo "Created: $(ls -d /tmp/bash-demo/*/)"

echo ""
echo "── Parameter Expansion ──"
FILE="/home/user/documents/report.pdf"
echo "Full path:  $FILE"
echo "Filename:   ${FILE##*/}"
echo "Extension:  ${FILE##*.}"
echo "Directory:  ${FILE%/*}"
echo "No ext:     ${FILE%.*}"
echo "Uppercase:  ${FILE^^}"

echo ""
echo "── Process Substitution ──"
diff <(echo "hello world") <(echo "hello linux") || true

echo ""
echo "── Arrays ──"
distros=("Ubuntu" "Fedora" "Arch" "Debian" "Rocky")
echo "All: ${distros[*]}"
echo "Count: ${#distros[@]}"
echo "First: ${distros[0]}"
echo "Last: ${distros[-1]}"
echo "Slice: ${distros[@]:1:3}"

echo ""
echo "── Associative Arrays ──"
declare -A pkg_mgr
pkg_mgr[debian]="apt"
pkg_mgr[fedora]="dnf"
pkg_mgr[arch]="pacman"
for distro in "${!pkg_mgr[@]}"; do
    echo "  $distro → ${pkg_mgr[$distro]}"
done

rm -rf /tmp/bash-demo
