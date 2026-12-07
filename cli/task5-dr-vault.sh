#!/bin/bash
set -e

RG2=az104-rg-region2
LOCATION2=westus
VAULT2=az104-rsv-region2

# Steps 1-3: Resource group and Recovery Services vault in a DIFFERENT region (West US)
az group create -n $RG2 -l $LOCATION2 -o table
az backup vault create -g $RG2 -n $VAULT2 -l $LOCATION2 --immutability-state Disabled -o none
echo "Recovery Services vault $VAULT2 created in $LOCATION2"

az backup vault list --query "[].{Vault:name, ResourceGroup:resourceGroup, Location:location}" -o table