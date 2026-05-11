#!/usr/bin/env bash
# text-processing.sh — Demonstrate awk, sed, grep, cut, sort, uniq
# Chapter 20: Essential Linux Commands
set -euo pipefail

DATA_FILE="/tmp/sample-data.csv"

# Create sample data
cat > "$DATA_FILE" << 'EOF'
name,department,salary,city
Alice,Engineering,95000,Austin
Bob,Marketing,72000,Denver
Carol,Engineering,105000,Seattle
Dave,Sales,68000,Austin
Eve,Engineering,110000,Denver
Frank,Marketing,75000,Seattle
Grace,Sales,82000,Austin
Hank,Engineering,98000,Denver
Iris,Marketing,70000,Seattle
Jack,Sales,71000,Austin
EOF

echo "=== Text Processing Power Tools ==="
echo "Data file: $DATA_FILE"
cat "$DATA_FILE"
echo ""

echo "── grep: Find engineers ──"
grep "Engineering" "$DATA_FILE"
echo ""

echo "── awk: Average salary by department ──"
awk -F, 'NR>1 {sum[$2]+=$3; count[$2]++} END {for (d in sum) printf "%s: $%d\n", d, sum[d]/count[d]}' "$DATA_FILE" | sort
echo ""

echo "── sed: Replace Austin with Dallas ──"
sed 's/Austin/Dallas/g' "$DATA_FILE" | head -5
echo ""

echo "── cut + sort + uniq: Unique cities ──"
cut -d, -f4 "$DATA_FILE" | tail -n +2 | sort | uniq -c | sort -rn
echo ""

echo "── awk: Salaries over 90k ──"
awk -F, 'NR>1 && $3 > 90000 {printf "%s (%s): $%s\n", $1, $2, $3}' "$DATA_FILE"
