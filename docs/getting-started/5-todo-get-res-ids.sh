RG_NAME="rg-aks-pract"
LOCATION="centralIndia"
AKS_NAME="aks-pract-cluster"
DEPLOY_NAME="aks-labs-deploy"

while IFS= read -r line; \
do echo "exporting $line"; \
export $line=$(az deployment group show -g ${RG_NAME} -n ${DEPLOY_NAME} --query "properties.outputs.${line}.value" -o tsv); \
done < <(az deployment group show -g $RG_NAME -n ${DEPLOY_NAME} --query "keys(properties.outputs)" -o tsv)