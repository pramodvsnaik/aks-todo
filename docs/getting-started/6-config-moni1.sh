
RG_NAME="rg-aks-pract"
LOCATION="centralIndia"
AKS_NAME="aks-pract-cluster"
DEPLOY_NAME="aks-labs-deploy"

grafanaDashboardId="/subscriptions/e313f3ee-c77e-4d07-887b-7584aba6b548/resourcegroups/rg-aks-pract/providers/microsoft.operationalinsights/workspaces/mylogsfwf2"
metricsWorkspaceId="/subscriptions/e313f3ee-c77e-4d07-887b-7584aba6b548/resourceGroups/rg-aks-pract/providers/Microsoft.Monitor/accounts/myprometheusfwf2"

az aks update \
--resource-group ${RG_NAME} \
--name ${AKS_NAME} \
--enable-azure-monitor-metrics \
--azure-monitor-workspace-resource-id ${metricsWorkspaceId} \
--no-wait
