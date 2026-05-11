#!/usr/bin/env bash
# examples.sh — Shell scripting examples covering key concepts
# Chapter 51: Shell Scripting
set -euo pipefail

echo "=== Shell Scripting Examples ==="
echo ""

echo "── Variables ──"
NAME="Linux"
VERSION=$(uname -r)
echo "OS: $NAME, Kernel: $VERSION"
echo ""

echo "── Conditionals ──"
FILE="/etc/os-release"
if [[ -f "$FILE" ]]; then
    echo "$FILE exists"
elif [[ -d "$FILE" ]]; then
    echo "$FILE is a directory"
else
    echo "$FILE does not exist"
fi
echo ""

echo "── Loops ──"
echo "For loop:"
for distro in Ubuntu Fedora Arch Debian; do
    echo "  - $distro"
done
echo ""

echo "While loop (reading lines):"
echo -e "line1\nline2\nline3" | while IFS= read -r line; do
    echo "  Read: $line"
done
echo ""

echo "── Functions ──"
greet() {
    local name="${1:-World}"
    echo "Hello, $name!"
}
greet "Linux User"
greet
echo ""

echo "── Arrays ──"
fruits=("apple" "banana" "cherry")
echo "Count: ${#fruits[@]}"
for fruit in "${fruits[@]}"; do
    echo "  $fruit"
done
echo ""

echo "── Error Handling ──"
safe_divide() {
    local a=$1 b=$2
    if [[ $b -eq 0 ]]; then
        echo "Error: division by zero" >&2
        return 1
    fi
    echo "$((a / b))"
}
safe_divide 10 3
safe_divide 10 0 || echo "  (caught the error)"
