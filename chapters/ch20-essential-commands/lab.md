# Lab 20: Essential Linux Commands

## Exercises

### Exercise 1: Disk Investigation
```bash
./scripts/disk-report.sh

# Find files larger than 100MB
sudo find / -type f -size +100M 2>/dev/null | head -10

# Check inode usage
df -i /
```

### Exercise 2: Process Management
```bash
./scripts/process-monitor.sh

# Start a background process and manage it
sleep 300 &
jobs
kill %1
```

### Exercise 3: Text Processing
```bash
./scripts/text-processing.sh

# Try your own:
# 1. Extract all unique departments
# 2. Find the highest-paid employee
# 3. Count employees per city
```
