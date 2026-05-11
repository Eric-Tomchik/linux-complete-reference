# Docker & Kubernetes Cheatsheet

## Docker

### Images
| Command | Description |
|---------|-------------|
| `docker pull image:tag` | Download image |
| `docker images` | List local images |
| `docker build -t name:tag .` | Build from Dockerfile |
| `docker rmi image` | Remove image |
| `docker image prune -a` | Remove unused images |

### Containers
| Command | Description |
|---------|-------------|
| `docker run image` | Run container |
| `docker run -d image` | Run detached (background) |
| `docker run -it image bash` | Run interactive shell |
| `docker run -p 8080:80 image` | Port mapping |
| `docker run -v /host:/container image` | Volume mount |
| `docker run --name myapp image` | Named container |
| `docker ps` | List running containers |
| `docker ps -a` | List all containers |
| `docker stop container` | Stop container |
| `docker start container` | Start stopped container |
| `docker rm container` | Remove container |
| `docker logs container` | View logs |
| `docker logs -f container` | Follow logs |
| `docker exec -it container bash` | Shell into running container |
| `docker inspect container` | Detailed info |

### Docker Compose
| Command | Description |
|---------|-------------|
| `docker compose up -d` | Start all services |
| `docker compose down` | Stop and remove |
| `docker compose ps` | List services |
| `docker compose logs -f` | Follow all logs |
| `docker compose exec svc bash` | Shell into service |
| `docker compose build` | Rebuild images |
| `docker compose pull` | Pull latest images |

### Cleanup
| Command | Description |
|---------|-------------|
| `docker system df` | Disk usage |
| `docker system prune -af` | Remove everything unused |
| `docker volume prune` | Remove unused volumes |

---

## Kubernetes (kubectl)

### Cluster Info
| Command | Description |
|---------|-------------|
| `kubectl cluster-info` | Cluster details |
| `kubectl get nodes` | List nodes |
| `kubectl top nodes` | Node resource usage |
| `kubectl config current-context` | Current context |
| `kubectl config get-contexts` | All contexts |

### Pods
| Command | Description |
|---------|-------------|
| `kubectl get pods` | List pods |
| `kubectl get pods -A` | All namespaces |
| `kubectl get pods -o wide` | With node/IP info |
| `kubectl describe pod name` | Pod details |
| `kubectl logs pod [-f]` | View/follow logs |
| `kubectl exec -it pod -- sh` | Shell into pod |
| `kubectl delete pod name` | Delete pod |
| `kubectl top pods` | Pod resource usage |

### Deployments
| Command | Description |
|---------|-------------|
| `kubectl get deployments` | List deployments |
| `kubectl create deployment name --image=img` | Create |
| `kubectl scale deployment name --replicas=3` | Scale |
| `kubectl set image deployment/name container=img:tag` | Update image |
| `kubectl rollout status deployment name` | Rollout status |
| `kubectl rollout undo deployment name` | Rollback |
| `kubectl rollout history deployment name` | History |

### Services
| Command | Description |
|---------|-------------|
| `kubectl get svc` | List services |
| `kubectl expose deployment name --port=80` | Expose |
| `kubectl port-forward svc/name 8080:80` | Port forward |

### Apply & Delete
| Command | Description |
|---------|-------------|
| `kubectl apply -f file.yaml` | Apply manifest |
| `kubectl apply -f dir/` | Apply all in directory |
| `kubectl delete -f file.yaml` | Delete resources |
| `kubectl diff -f file.yaml` | Preview changes |

### Debug
| Command | Description |
|---------|-------------|
| `kubectl get events --sort-by=.metadata.creationTimestamp` | Events |
| `kubectl run debug --image=busybox -it --rm -- sh` | Debug pod |
| `kubectl auth can-i create pods` | Check permissions |
