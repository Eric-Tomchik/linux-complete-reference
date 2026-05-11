# Lab 35: SSH Mastery

## Exercises

### Exercise 1: SSH Key Setup
```bash
./scripts/ssh-key-setup.sh
```

### Exercise 2: SSH Config
```bash
cat > ~/.ssh/config << EOF
Host lab-node1
    HostName 192.168.56.11
    User vagrant
    IdentityFile ~/.vagrant.d/insecure_private_key
    StrictHostKeyChecking no

Host lab-*
    Port 22
    ForwardAgent no
EOF
```

### Exercise 3: SSH Tunneling
```bash
# Local port forward (access remote:8080 via localhost:9090)
ssh -L 9090:localhost:8080 user@remote

# Remote port forward (expose local:3000 on remote:8080)
ssh -R 8080:localhost:3000 user@remote

# SOCKS proxy
ssh -D 1080 user@remote
```

### Exercise 4: Review Hardening
```bash
./scripts/ssh-hardening.sh
```
