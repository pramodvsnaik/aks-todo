RG_NAME="rg-aks-pract"
LOCATION="centralIndia"
AKS_NAME="aks-pract-cluster"


az aks nodepool add \
--resource-group ${RG_NAME} \
--cluster-name ${AKS_NAME} \
--mode User \
--name userpool \
--node-count 1