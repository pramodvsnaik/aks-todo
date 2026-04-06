RG_NAME="rg-aks-pract"
LOCATION="centralIndia"
AKS_NAME="aks-pract-cluster"
DEPLOY_NAME="aks-labs-deploy"

az aks get-credentials \
  --resource-group ${RG_NAME} \
  --name ${AKS_NAME}