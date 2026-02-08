#!/bin/bash
# Deploy Super Mario on Kubernetes
# Works with minikube, kind, or cloud K8s (EKS, GKE, AKS)

set -e

echo "🎮 Deploying Super Mario on Kubernetes..."

# Optional: Create namespace (uncomment if you want to use it)
# kubectl apply -f namespace.yaml
# kubectl apply -f supermario-deployment.yaml -f supermario-service.yaml -n games

kubectl apply -f supermario-deployment.yaml
kubectl apply -f supermario-service.yaml

echo ""
echo "⏳ Waiting for deployment to be ready..."
kubectl rollout status deployment/supermario --timeout=120s

echo ""
echo "✅ Super Mario deployed!"
echo ""
echo "To access the game:"
echo "  • Minikube:  run 'minikube service supermario-svc'"
echo "  • Cloud:     kubectl get svc supermario-svc (use EXTERNAL-IP)"
echo "  • Port-fwd:  kubectl port-forward svc/supermario-svc 8080:80"
echo ""
