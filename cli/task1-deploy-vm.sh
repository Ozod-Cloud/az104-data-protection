#!/bin/bash
set -e

RG=az104-rg-region1
LOCATION=eastus
TEMPLATE=templates/az104-10-vms-edge-template.json
PARAMS=templates/az104-10-vms-edge-parameters.json

read -s -p "Admin password (12+ chars): " ADMIN_PASS
echo

# Lab steps 6 & 9: Standard_D2s_v5 -> Standard_D2s_v3 (template + parameters)
sed -i 's/Standard_D2s_v5/Standard_D2s_v3/g' $TEMPLATE $PARAMS
grep -n "Standard_D2s" $TEMPLATE $PARAMS || true

# Lab step 11: Resource group in East US
az group create -n $RG -l $LOCATION -o table

# Lab step 12: Deploy template
echo "Deploying VM (about 5 minutes)..."
az deployment group create -g $RG -n task1-vm \
  --template-file $TEMPLATE \
  --parameters @$PARAMS \
  --parameters adminUsername=localadmin adminPassword="$ADMIN_PASS" \
  --query "properties.provisioningState" -o tsv

# Verify: one VM and one VNet
az vm list -g $RG -d --query "[].{Name:name, Size:hardwareProfile.vmSize, State:powerState, PrivateIP:privateIps}" -o table
az network vnet list -g $RG --query "[].{VNet:name, Prefix:addressSpace.addressPrefixes[0]}" -o table