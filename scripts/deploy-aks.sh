#!/bin/bash

RESOURCE_GROUP="techshop-rg"
CLUSTER_NAME="techshop-aks"
ACR_NAME="techshopregistry"
LOCATION="francecentral"

# Créer le cluster AKS avec intégration ACR
az aks create \
    --resource-group $RESOURCE_GROUP \
    --name $CLUSTER_NAME \
    --node-count 2 \
    --node-vm-size Standard_D2s_v3 \
    --enable-managed-identity \
    --attach-acr $ACR_NAME \
    --location $LOCATION

# Récupérer les credentials
az aks get-credentials --resource-group $RESOURCE_GROUP --name $CLUSTER_NAME

# Vérifier les nœuds
kubectl get nodes

# Installer Ingress Controller NGINX
helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
helm repo update
helm install ingress-nginx ingress-nginx/ingress-nginx \
    --namespace ingress-nginx \
    --create-namespace \
    --set controller.service.type=LoadBalancer

echo "✅ Cluster AKS créé avec succès !"