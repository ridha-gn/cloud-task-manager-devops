# Kubernetes Deployment Guide

## Prerequisites
- Working Kubernetes cluster (Minikube, Kind, or cloud provider)
- kubectl configured
- Docker image built and pushed to registry

## Deployment Steps

1. **Build and push Docker image:**
   ```bash
   cd backend
   docker build -t cloud-task-manager:latest .
   # For real deployment, push to container registry
   # docker tag cloud-task-manager:latest your-registry/cloud-task-manager:latest
   # docker push your-registry/cloud-task-manager:latest
