 #bin/bash

 RG_NAME="rg-aks-pract"
 LOCATION="centralIndia"
 #az login
 az group create --name ${RG_NAME} --location ${LOCATION}

 az group deployment create \
 --name aks-labs-deploy \
 --resource-group ${RG_NAME} \
 --template-file ./assets/aks-labs-deploy.json \
 --parameters userObjectId=${USER_ID} \
 --no-wait