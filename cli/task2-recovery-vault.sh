#!/bin/bash
set -e

RG=az104-rg-region1
LOCATION=eastus
VAULT=az104-rsv-region1

# Steps 1-4: Create Recovery Services vault in the same region as the VM
az backup vault create -g $RG -n $VAULT -l $LOCATION --immutability-state Disabled -o none

az backup vault show -g $RG -n $VAULT \
  --query "{Name:name, Location:location, State:properties.provisioningState}" -o table

# Steps 6-10: Review backup configuration (Geo-redundant) and soft delete (14 days)
echo "--- Backup configuration and soft delete ---"
az backup vault backup-properties show -g $RG -n $VAULT -o jsonc