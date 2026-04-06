#!/bin/bash

K8S_VERSION="1.35.0"
 RG_NAME="rg-aks-pract"
 LOCATION="centralIndia"
 ASK_NAME="aks-pract-cluster"

az aks create \
--resource-group ${RG_NAME} \
--name ${ASK_NAME} \
--location ${LOCATION} \
--tier standard \
--kubernetes-version ${K8S_VERSION} \
--os-sku AzureLinux \
--nodepool-name systempool \
--node-count 2 \
--load-balancer-sku standard \
--network-plugin azure \
--network-plugin-mode overlay \
--network-dataplane cilium \
--network-policy cilium \
--enable-managed-identity \
--enable-workload-identity \
--enable-oidc-issuer \
--enable-acns \
--generate-ssh-keys \
--query name -o tsv