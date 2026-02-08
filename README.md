# 🎮 Super Mario on Kubernetes

Deploy the classic Super Mario Bros game on Kubernetes — works with **minikube**, **kind**, **EKS**, **GKE**, or any K8s cluster.

---

## 📁 Project Structure

```
DevOps-Project-12/
├── supermario-deployment.yaml   # K8s Deployment (pods, replicas, resources)
├── supermario-service.yaml      # K8s Service (LoadBalancer to expose the game)
├── namespace.yaml               # Optional: isolate in a 'games' namespace
├── deploy.sh                    # One-command deploy script
├── kustomization.yaml           # Optional: use 'kubectl apply -k .'
└── README.md
```

---

## 🚀 Quick Start

### Option 1: Using the deploy script

```bash
chmod +x deploy.sh
./deploy.sh
```

### Option 2: Manual kubectl

```bash
kubectl apply -f supermario-deployment.yaml
kubectl apply -f supermario-service.yaml
```

### Option 3: Kustomize

```bash
kubectl apply -k .
```

---

## 🌐 Access the Game

### Minikube
```bash
minikube service supermario-svc
```

### Cloud (EKS, GKE, AKS)
```bash
kubectl get svc supermario-svc
# Use the EXTERNAL-IP in your browser (e.g. http://<EXTERNAL-IP>)
```

### Local cluster (kind, Docker Desktop, etc.)
```bash
kubectl port-forward svc/supermario-svc 8080:80
# Open http://localhost:8080 in your browser
```

---

## 🔧 Customize Your Deployment

### Change the number of replicas
Edit `supermario-deployment.yaml`:
```yaml
spec:
  replicas: 2  # Run 2 game instances
```

### Use a different game image
Replace the image in `supermario-deployment.yaml`:
```yaml
containers:
  - name: supermario
    image: bharathshetty4/supermario   # Alternative image
    # Note: Some images use port 80 instead of 8080 — adjust targetPort in service if needed
```

### Use a dedicated namespace
```bash
kubectl apply -f namespace.yaml
kubectl apply -f supermario-deployment.yaml -f supermario-service.yaml -n games
```

---

## 🧹 Clean Up

```bash
kubectl delete -f supermario-deployment.yaml -f supermario-service.yaml
# Or, if using namespace:
kubectl delete -f supermario-deployment.yaml -f supermario-service.yaml -n games
kubectl delete namespace games
```

---

## 📋 Prerequisites

- **kubectl** installed and configured
- A running Kubernetes cluster (minikube, kind, EKS, GKE, AKS, etc.)
- For cloud clusters: `kubectl` context pointing to your cluster

---

## 🎯 What This Project Demonstrates

- **Deployment** — Running containerized apps on K8s
- **Service** — Exposing pods via LoadBalancer
- **Resource limits** — CPU and memory requests/limits
- **Labels & selectors** — Linking Deployments and Services

---

*Ready to play? Deploy and enjoy!* 🍄⭐
