# Lab 26: Systemd and the Boot Process

## Exercises

### Exercise 1: Explore Boot
```bash
./scripts/systemd-overview.sh
systemd-analyze blame | head -10
```

### Exercise 2: Service Management
```bash
# Check a service
systemctl status sshd
systemctl is-enabled sshd

# View the unit file
systemctl cat sshd
```

### Exercise 3: Create a Custom Service
```bash
./scripts/create-service.sh myapp > /tmp/myapp.service
cat /tmp/myapp.service
```

### Exercise 4: Journal
```bash
# View recent logs
journalctl -n 50

# Follow a service log
journalctl -u sshd -f

# Logs since last boot
journalctl -b
```
