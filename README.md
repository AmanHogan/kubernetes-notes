# Kubernetes Intro

Hands-on learning workspace for Kubernetes fundamentals using Minikube.

## Structure

| Folder             | Description                                                         |
| ------------------ | ------------------------------------------------------------------- |
| `notes/`           | General K8s notes: kubectl commands, ingress reference              |
| `01-nginx/`        | Hello-world: deploy nginx with a Deployment + Service               |
| `02-mongo-stack/`  | MongoDB + Mongo Express stack with Secrets, ConfigMaps, and Ingress |
| `03-redis-on-k8s/` | Deploy a custom Redis server image to Minikube via NodePort         |
| `redis-java/`      | CodeCrafters "Build Your Own Redis" Java implementation             |

## Prerequisites

- [Minikube](https://minikube.sigs.k8s.io/) installed and running
- [kubectl](https://kubernetes.io/docs/tasks/tools/) configured
- Docker available (Minikube uses Docker driver)

## Quick Start

```bash
# Start Minikube
minikube start --driver=docker

# Enable Ingress addon (needed for 02-mongo-stack)
minikube addons enable ingress
```

## Projects

### 01 — Nginx Hello World

Basic Deployment and ClusterIP Service. Good first K8s resource to apply.

```bash
kubectl apply -f 01-nginx/deployment.yaml
kubectl apply -f 01-nginx/service.yaml
```

### 02 — MongoDB + Mongo Express

Full stack with Secrets, ConfigMaps, Deployments, Services, and Ingress.

```bash
cd 02-mongo-stack && ./setup.sh
```

Add `127.0.0.1 mongo.local` to `/etc/hosts`, then visit http://mongo.local.

### 03 — Redis on K8s

Builds and deploys the custom Redis server (from `redis-java/`) to Minikube.

```bash
cd 03-redis-on-k8s && ./deploy.sh
```
