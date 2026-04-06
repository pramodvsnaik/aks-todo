RG_NAME="rg-aks-pract"
LOCATION="centralIndia"
AKS_NAME="aks-pract-cluster"

az aks nodepool update \
--resource-group ${RG_NAME} \
--cluster-name ${AKS_NAME} \
--name systempool \
--node-taints CriticalAddonsOnly=true:NoSchedule