# Lab 51: Shell Scripting

## Exercises

### Exercise 1: Use the Template
```bash
cp scripts/script-template.sh /tmp/my-script.sh
chmod +x /tmp/my-script.sh

# Customize and run
/tmp/my-script.sh --verbose arg1 arg2
/tmp/my-script.sh --dry-run
/tmp/my-script.sh --help
```

### Exercise 2: Write a Backup Script
Write a script that:
1. Accepts a source directory as an argument
2. Creates a timestamped tar.gz archive
3. Keeps only the last 5 backups
4. Logs its actions

### Exercise 3: Write a System Monitor
Write a script that:
1. Checks CPU, memory, and disk usage
2. Alerts if any exceed 80%
3. Can run via cron
```
