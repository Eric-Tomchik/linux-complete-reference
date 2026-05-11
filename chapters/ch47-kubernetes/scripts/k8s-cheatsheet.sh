#!/usr/bin/env bash
# k8s-cheatsheet.sh — Essential kubectl commands
# Chapter 47: Kubernetes and Container Orchestration
set -euo pipefail

echo "=== Kubernetes kubectl Cheatsheet ==="
echo ""
echo "── Cluster Info ──"
echo "  kubectl cluster-info"
echo "  kubectl get nodes"
echo "  kubectl top nodes"
echo ""
echo "── Pods ──"
echo "  kubectl get pods -A                     # All namespaces"
echo "  kubectl get pods -o wide                # With node info"
echo "  kubectl describe pod <name>"
echo "  kubectl logs <pod> [-f]                 # View/follow logs"
echo "  kubectl exec -it <pod> -- /bin/sh       # Shell into pod"
echo ""
echo "── Deployments ──"
echo "  kubectl get deployments"
echo "  kubectl create deployment nginx --image=nginx:latest"
echo "  kubectl scale deployment nginx --replicas=3"
echo "  kubectl rollout status deployment nginx"
echo "  kubectl rollout undo deployment nginx"
echo ""
echo "── Services ──"
echo "  kubectl get svc"
echo "  kubectl expose deployment nginx --port=80 --type=NodePort"
echo ""
echo "── Debug ──"
echo "  kubectl get events --sort-by=.metadata.creationTimestamp"
echo "  kubectl run debug --image=busybox -it --rm -- sh"
echo ""

if command -v kubectl &>/dev/null; then
    echo "── Current Context ──"
    kubectl config current-context 2>/dev/null || echo "No context configured"
    echo ""
    echo "── Cluster Status ──"
    kubectl get nodes 2>/dev/null || echo "Cannot connect to cluster"
fi
