#!/usr/bin/env bash
# docker-cleanup.sh — Clean up Docker resources
# Chapter 46: Containers and Docker
set -euo pipefail

echo "=== Docker Cleanup ==="
echo ""

echo "── Before ──"
echo "Containers: $(docker ps -aq 2>/dev/null | wc -l)"
echo "Images:     $(docker images -q 2>/dev/null | wc -l)"
echo "Volumes:    $(docker volume ls -q 2>/dev/null | wc -l)"
echo "Networks:   $(docker network ls -q 2>/dev/null | wc -l)"

if [[ "${1:-}" == "--force" ]]; then
    echo ""
    echo "Removing stopped containers..."
    docker container prune -f 2>/dev/null

    echo "Removing unused images..."
    docker image prune -af 2>/dev/null

    echo "Removing unused volumes..."
    docker volume prune -f 2>/dev/null

    echo "Removing unused networks..."
    docker network prune -f 2>/dev/null

    echo ""
    echo "── After ──"
    docker system df 2>/dev/null
else
    echo ""
    echo "── Disk Usage ──"
    docker system df 2>/dev/null
    echo ""
    echo "Run with --force to clean up: $0 --force"
fi
