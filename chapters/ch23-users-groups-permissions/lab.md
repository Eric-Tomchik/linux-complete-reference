# Lab 23: Users, Groups, and Permissions

## Exercises

### Exercise 1: User Management
```bash
# Create a test user
sudo useradd -m -s /bin/bash testuser
sudo passwd testuser

# Create a group and add user
sudo groupadd developers
sudo usermod -aG developers testuser
id testuser
groups testuser

# Clean up
sudo userdel -r testuser
sudo groupdel developers
```

### Exercise 2: Permission Practice
```bash
./scripts/permission-demo.sh

# Challenge: Set permissions so that:
# - Owner can read/write/execute
# - Group can read/execute
# - Others have no access
# Answer: chmod 750 filename
```

### Exercise 3: Security Audit
```bash
sudo ./scripts/user-audit.sh
```
