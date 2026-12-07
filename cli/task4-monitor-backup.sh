#!/bin/bash
set -e

RG=az104-rg-region1
LOCATION=eastus
VAULT=az104-rsv-region1
SA=az104diag$RANDOM$RANDOM

# Steps 1-4: Storage account (Standard, LRS)
az storage account create -g $RG -n $SA -l $LOCATION \
  --kind StorageV2 --sku Standard_LRS --min-tls-version TLS1_2 -o none
echo "Storage account $SA created"

# Steps 5-11: Diagnostic setting on the vault -> archive to storage account
VAULT_ID=$(az backup vault show -g $RG -n $VAULT --query id -o tsv)
SA_ID=$(az storage account show -g $RG -n $SA --query id -o tsv)

LOGS='[
  {"category":"AzureBackupReport","enabled":true},
  {"category":"AddonAzureBackupJobs","enabled":true},
  {"category":"AddonAzureBackupAlerts","enabled":true},
  {"category":"AzureSiteRecoveryJobs","enabled":true},
  {"category":"AzureSiteRecoveryEvents","enabled":true}
]'

az monitor diagnostic-settings create -n LogsAndMetricsToStorage \
  --resource $VAULT_ID --storage-account $SA_ID --logs "$LOGS" -o none
echo "Diagnostic setting LogsAndMetricsToStorage created"

az monitor diagnostic-settings show -n LogsAndMetricsToStorage --resource $VAULT_ID \
  --query "logs[?enabled].category" -o tsv

# Steps 12-14: Backup jobs and details of the VM backup job
az backup job list -g $RG -v $VAULT \
  --query "[].{Operation:properties.operation, VM:properties.entityFriendlyName, Status:properties.status, Start:properties.startTime}" -o table

JOB=$(az backup job list -g $RG -v $VAULT --query "[?properties.operation=='Backup'] | [0].name" -o tsv)
az backup job show -g $RG -v $VAULT -n $JOB \
  --query "{Operation:properties.operation, Status:properties.status, Duration:properties.duration, Tasks:properties.extendedInfo.tasksList[].taskId}" -o jsonc