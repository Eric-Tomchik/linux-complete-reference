# Lab 47: Kubernetes

## Prerequisites
Install a local cluster:
```bash
# Option 1: k3s (recommended)
curl -sfL https://get.k3s.io | sh -

# Option 2: minikube
minikube start
```

## Exercises

### Exercise 1: Deploy nginx
```bash
kubectl apply -f configs/nginx-deployment.yaml
kubectl get pods -w
kubectl get svc nginx
```

### Exercise 2: Scale and Update
```bash
kubectl scale deployment nginx --replicas=5
kubectl set image deployment/nginx nginx=nginx:1.26-alpine
kubectl rollout status deployment nginx
```

### Exercise 3: Debug
```bash
kubectl describe pod <pod-name>
kubectl logs <pod-name>
kubectl exec -it <pod-name> -- /bin/sh
```
