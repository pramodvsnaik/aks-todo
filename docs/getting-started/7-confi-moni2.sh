RG_NAME="rg-aks-pract"
LOCATION="centralIndia"
AKS_NAME="aks-pract-cluster"
DEPLOY_NAME="aks-labs-deploy"
logWorkspaceId="mylogsfwf2"

az aks enable-addons \
--resource-group ${RG_NAME} \
--name ${AKS_NAME} \
--addon monitoring \
--workspace-resource-id ${logWorkspaceId} \
--no-wait