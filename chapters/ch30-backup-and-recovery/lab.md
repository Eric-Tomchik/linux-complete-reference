# Lab 30: Backup and Recovery

## Exercises

### Exercise 1: rsync Backup
```bash
./scripts/backup-home.sh ~ /tmp/backups
ls -la /tmp/backups/
```

### Exercise 2: tar Archives
```bash
# Create compressed archive
tar czf /tmp/etc-backup.tar.gz /etc/ 2>/dev/null
ls -lh /tmp/etc-backup.tar.gz

# List contents
tar tzf /tmp/etc-backup.tar.gz | head -20

# Extract to a directory
mkdir /tmp/etc-restore
tar xzf /tmp/etc-backup.tar.gz -C /tmp/etc-restore
```

### Exercise 3: Incremental with rsync
```bash
rsync -avh --link-dest=/tmp/backups/latest ~/Documents/ /tmp/backups/incremental/
```
