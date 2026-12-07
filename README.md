# AZ-104 Lab 10 – Implement Data Protection (CLI)

Hands-on lab from the Microsoft AZ-104 course, completed mostly with **Azure CLI** instead of the portal.
Goal: protect a virtual machine with Azure Backup, monitor backups and replicate the VM to another region with Azure Site Recovery.

## Tasks

| Task | What was done | File |
|---|---|---|
| 1 | Deployed a Windows VM from an ARM template (size changed D2s_v5 → D2s_v3 withsks

| Task | What was done | (East US) |b 10 – Implement Data Prot# AZ-104 Lab 1|
| 2 | Created Recovery Services vaulttion (CLI)

Hands-on (Geo-redundant, soft delete 14 days) |ction (CLI)

Hands-on lab from |
| 3 | Created backup policyata Protection ((Daily 12:00 AM Eastern, instant restore 2 days), enabled VM backup and rancrosoft AZ-104 c| AZ-104 Lab 10 – Implement|
| 4 | Storage account and diagnostic settingLI)

Hands-on lab from the (Backup reports, jobs, alerts, ASR jobs and events), reviewed backup job details | AZ-104 course, completed mostl|
| 5 | Created DR vaultent Data Protection (inAZ-104 Lab 10with CLI, then enabledement Data Protection (CLreplication East US → West US in the portal |CLI)

Hands-on lab from t|

## Key concepts

-lement Data Protection (CLI)
– stores backups and recovery points; must be in the same region as the protected VM.
-04 course, complete– schedule (when) + retention (how long) + instant restore snapshots.
-e Microsoft AZ-10– deleted backup data stays recoverable for 14 days (ransomware protection).
-soft AZ-104 course, compl– send backup and ASR logs to a storage account or Log Analytics for monitoring.
- AZ-104 course, completed– replicates a VM to another region; the DR vault must be in a different region. RTO/RPO define how fast and with how little data loss you recover.

## Real-world issues I hit

-al machine with Azure Backup, monitor bac– AZ-104 Lab 10 – Implement Dafrom-104 Lab 10 – Implement Data Protection (CL The policy requiredplement Data Protection (CLI)

Hands-on l the CLI sends no value by default. Fixed withLI)

Hands-on lab from the Micros Reading Lab 10 – Implement DataandZ-104 Lab 10 –in the error found the root cause.
-tection (CLI)

Hands-on lab from the Mwhen creating the backup policy – schedule time was changed but retention times were not; both must match. Fixed withth **A
-AZ-104 Lab 10 – Implement Dat(`githubusercontent.com` without Protection (CLI)

Hands-on lab from verified downloads withent Data 
-AZ-104 Lab 10 – Implerequires many components (cache storage, replica disks, mappings, automation account); the portal's Disaster recovery wizard creates them automatically, so it was used for that step.

## Skills demonstrated

Azure CLI · Bash scripting · ARM templates · Azure Backup · Recovery Services vault · Backup policies · Azure Monitor diagnostic settings · Azure Site Recovery · Azure Policy troubleshooting · jq · Git/GitHub
