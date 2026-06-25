#!/bin/bash

RESOURCE_GROUP="techshop-rg"
STORAGE_ACCOUNT="techshopdatalake"
DATA_FACTORY_NAME="techshop-adf"
LOCATION="francecentral"

# Créer ADLS Gen2
az storage account create \
    --name $STORAGE_ACCOUNT \
    --resource-group $RESOURCE_GROUP \
    --location $LOCATION \
    --sku Standard_LRS \
    --kind StorageV2 \
    --hierarchical-namespace true

# Créer les conteneurs / répertoires
az storage fs create --account-name $STORAGE_ACCOUNT -n raw
az storage fs create --account-name $STORAGE_ACCOUNT -n processed

az storage fs directory create --account-name $STORAGE_ACCOUNT -f raw -d commandes
az storage fs directory create --account-name $STORAGE_ACCOUNT -f processed -d commandes

# Créer Data Factory
az datafactory create \
    --resource-group $RESOURCE_GROUP \
    --factory-name $DATA_FACTORY_NAME \
    --location $LOCATION

echo "✅ ADLS Gen2 et Data Factory créés !"