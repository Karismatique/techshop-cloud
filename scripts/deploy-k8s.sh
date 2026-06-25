#!/bin/bash

# Appliquer les manifestes
kubectl apply -f kubernetes/namespace.yaml
kubectl apply -f kubernetes/configmap.yaml
kubectl apply -f kubernetes/secret.yaml
kubectl apply -f kubernetes/redis-deployment.yaml
kubectl apply -f kubernetes/backend-deployment.yaml
kubectl apply -f kubernetes/frontend-deployment.yaml
kubectl apply -f kubernetes/ingress.yaml

# Vérifier l'état des pods
echo "🔍 Vérification des pods..."
kubectl get pods -n production
kubectl get services -n production
kubectl get ingress -n production

# Tester l'auto-healing
echo "🧪 Test d'auto-healing : suppression d'un pod..."
POD=$(kubectl get pods -n production -l app=backend -o jsonpath='{.items[0].metadata.name}')
kubectl delete pod $POD -n production
sleep 5
kubectl get pods -n production -l app=backend

echo "✅ Déploiement terminé !"