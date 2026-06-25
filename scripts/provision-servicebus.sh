#!/bin/bash

RESOURCE_GROUP="techshop-rg"
NAMESPACE_NAME="techshop-sb"
QUEUE_NAME="commandes"
LOCATION="francecentral"

# Créer le namespace Service Bus
az servicebus namespace create \
    --resource-group $RESOURCE_GROUP \
    --name $NAMESPACE_NAME \
    --location $LOCATION \
    --sku Standard

# Créer la queue
az servicebus queue create \
    --resource-group $RESOURCE_GROUP \
    --namespace-name $NAMESPACE_NAME \
    --name $QUEUE_NAME \
    --max-size 1024

# Récupérer la chaîne de connexion
CONNECTION_STRING=$(az servicebus namespace authorization-rule keys list \
    --resource-group $RESOURCE_GROUP \
    --namespace-name $NAMESPACE_NAME \
    --name RootManageSharedAccessKey \
    --query primaryConnectionString \
    -o tsv)

echo "🔑 Chaîne de connexion Service Bus :"
echo $CONNECTION_STRING