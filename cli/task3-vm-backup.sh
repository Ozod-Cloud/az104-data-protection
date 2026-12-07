#!/bin/bash
set -e

RG=az104-rg-region1
VAULT=az104-rsv-region1
VM=az104-10-vm0
POLICY=az104-backup
RUNTIME="2026-01-01T00:00:00+00:00"

# Steps 4-6: Standard policy - Daily 12:00 AM Eastern Time, instant restore 2 days
az backup policy get-default-for-vm -g $RG -v $VAULT > default-policy.json
jq --arg n "$POLICY" --arg t "$RUNTIME" '
  .name = $n
  | .properties.schedulePolicy.scheduleRunFrequency = "Daily"
  | .properties.schedulePolicy.scheduleRunTimes = [$t]
  | (.. | objects | select(has("retentionTimes")) | .retentionTimes) = [$t]
  | .properties.timeZone = "Eastern Standard Time"
  | .properties.instantRpRetentionRangeInDays = 2
' default-policy.json > templates/az104-backup-policy.json
rm default-policy.json

az backup policy create -g $RG -v $VAULT -n $POLICY \
  --backup-management-type AzureIaasVM \
  --policy @templates/az104-backup-policy.json -o none
echo "Backup policy $POLICY created"

az backup policy show -g $RG -v $VAULT -n $POLICY \
  --query "{Name:name, Frequency:properties.schedulePolicy.scheduleRunFrequency, Time:properties.schedulePolicy.scheduleRunTimes[0], TimeZone:properties.timeZone, InstantRP:properties.instantRpRetentionRangeInDays}" -o table

# Steps 7-8: Enable backup for the VM (about 2 minutes)
echo "Enabling backup for $VM..."
az backup protection enable-for-vm -g $RG -v $VAULT --vm $VM --policy-name $POLICY -o none
echo "Backup enabled for $VM"

# Step 12: Backup now (default retention 30 days) - don't wait for completion
RETAIN=$(date -u -d '+30 days' '+%d-%m-%Y')
az backup protection backup-now -g $RG -v $VAULT \
  --container-name $VM --item-name $VM \
  --backup-management-type AzureIaasVM --retain-until $RETAIN -o none
echo "Backup now triggered (retain until $RETAIN)"

# Steps 10-11: Backup items and jobs
az backup item list -g $RG -v $VAULT \
  --query "[].{VM:properties.friendlyName, Policy:properties.policyName, Health:properties.healthStatus, LastBackup:properties.lastBackupStatus}" -o table
az backup job list -g $RG -v $VAULT \
  --query "[].{Operation:properties.operation, Status:properties.status, Start:properties.startTime}" -o table