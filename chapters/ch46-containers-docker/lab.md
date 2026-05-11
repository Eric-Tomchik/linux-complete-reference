# Lab 46: Containers and Docker

## Exercises

### Exercise 1: Docker Basics
```bash
docker run hello-world
docker run -it ubuntu:24.04 bash
docker ps -a
```

### Exercise 2: Build a Container
```bash
# Use the example Dockerfile as a reference
cat scripts/Dockerfile.example

# Build a simple web server
mkdir -p /tmp/docker-lab && cd /tmp/docker-lab
cat > Dockerfile << 'EOF'
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/
EOF
echo "<h1>Hello from Docker!</h1>" > index.html
docker build -t my-web .
docker run -d -p 8080:80 my-web
curl localhost:8080
docker stop $(docker ps -q --filter ancestor=my-web)
```

### Exercise 3: Docker Compose
```bash
# See labs/docker-compose.yml for a full example
```

### Exercise 4: Cleanup
```bash
./scripts/docker-cleanup.sh
./scripts/docker-cleanup.sh --force
```
