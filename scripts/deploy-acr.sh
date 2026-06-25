#!/bin/bash

# Variables
RESOURCE_GROUP="techshop-rg"
ACR_NAME="techshopregistry"
LOCATION="francecentral"
API_IMAGE="techshop-api"
FRONTEND_IMAGE="techshop-frontend"
VERSION="v1.0.0"

# Créer le Resource Group
az group create --name $RESOURCE_GROUP --location $LOCATION

# Créer l'ACR
az acr create \
    --name $ACR_NAME \
    --resource-group $RESOURCE_GROUP \
    --sku Standard \
    --admin-enabled true

# Récupérer le login server
LOGIN_SERVER=$(az acr show --name $ACR_NAME --query loginServer -o tsv)

# Connexion à l'ACR
az acr login --name $ACR_NAME

# Build et push API
docker build -t $API_IMAGE:$VERSION -t $API_IMAGE:latest ./backend
docker tag $API_IMAGE:$VERSION $LOGIN_SERVER/$API_IMAGE:$VERSION
docker tag $API_IMAGE:latest $LOGIN_SERVER/$API_IMAGE:latest
docker push $LOGIN_SERVER/$API_IMAGE:$VERSION
docker push $LOGIN_SERVER/$API_IMAGE:latest

# Build et push Frontend
docker build -t $FRONTEND_IMAGE:$VERSION -t $FRONTEND_IMAGE:latest ./frontend
docker tag $FRONTEND_IMAGE:$VERSION $LOGIN_SERVER/$FRONTEND_IMAGE:$VERSION
docker tag $FRONTEND_IMAGE:latest $LOGIN_SERVER/$FRONTEND_IMAGE:latest
docker push $LOGIN_SERVER/$FRONTEND_IMAGE:$VERSION
docker push $LOGIN_SERVER/$FRONTEND_IMAGE:latest

echo "✅ Images poussées avec succès !"
echo "📦 API: $LOGIN_SERVER/$API_IMAGE:$VERSION"
echo "📦 Frontend: $LOGIN_SERVER/$FRONTEND_IMAGE:$VERSION"