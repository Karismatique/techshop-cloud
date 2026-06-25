#!/bin/bash

RESOURCE_GROUP="techshop-rg"
SERVER_NAME="techshop-sql-server"
DB_NAME="techshop-db"
ADMIN_USER="techshopadmin"
ADMIN_PASSWORD="VotreMotDePasseFort123!"
LOCATION="francecentral"

# Créer le serveur SQL
az sql server create \
    --name $SERVER_NAME \
    --resource-group $RESOURCE_GROUP \
    --location $LOCATION \
    --admin-user $ADMIN_USER \
    --admin-password $ADMIN_PASSWORD

# Configurer le firewall pour autoriser les services Azure
az sql server firewall-rule create \
    --resource-group $RESOURCE_GROUP \
    --server $SERVER_NAME \
    --name "AllowAzureServices" \
    --start-ip-address 0.0.0.0 \
    --end-ip-address 0.0.0.0

# Créer la base de données (vCore - Flexible)
az sql db create \
    --resource-group $RESOURCE_GROUP \
    --server $SERVER_NAME \
    --name $DB_NAME \
    --edition GeneralPurpose \
    --family Gen5 \
    --capacity 2 \
    --compute-model Serverless

echo "✅ Azure SQL Database provisionnée !"