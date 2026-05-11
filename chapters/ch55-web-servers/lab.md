# Lab 55: Web Servers

## Exercises

### Exercise 1: Nginx Setup
```bash
./scripts/nginx-setup.sh mysite.local
curl http://localhost
```

### Exercise 2: Reverse Proxy
```bash
# Review the configuration
cat configs/nginx-reverse-proxy.conf

# Start a simple backend
python3 -m http.server 3000 &

# Configure nginx as reverse proxy
```

### Exercise 3: Apache Setup (comparison)
```bash
sudo apt install apache2
sudo systemctl start apache2
curl http://localhost
```
