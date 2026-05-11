# Lab 25: Process Management

## Exercises

### Exercise 1: Process Exploration
```bash
./scripts/process-explorer.sh

# Explore /proc for a running process
PID=$$
ls /proc/$PID/
cat /proc/$PID/status | head -10
cat /proc/$PID/cmdline
```

### Exercise 2: Job Control
```bash
# Start background jobs
sleep 600 &
sleep 700 &
jobs

# Bring to foreground and background
fg %1          # Ctrl+Z to stop
bg %1          # Resume in background

# Kill all sleep jobs
kill %1 %2
```

### Exercise 3: Signals
```bash
# Start a process and send signals
sleep 1000 &
PID=$!

kill -STOP $PID   # Pause
ps aux | grep $PID

kill -CONT $PID   # Resume
kill -TERM $PID   # Graceful stop
```
