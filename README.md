# AZ-104 Lab 10 – Implement Data Protection (CLI)

Hands-on lab from the Microsoft AZ-104 course, completed mostly with **Azure CLI** instead of the portal.
Goal: protect a VM with Azure Backup, monitor backups and replicate the VM to another region with Azure Site Recovery.

## Tasks

| Task | What was done | File |
|---|---|---|
| 1 | Deployed a Windows VM from an ARM template (D2s_v5 → D2s_v3 with `sed`) in East US | `cli/task1-deploy-vm.sh` |
| 2 | Recovery Services vault `az104-rsv-region1` (Geo-redundant, soft delete 14 days) | `cli/task2-recovery-vault.sh` |
| 3 | Backup policy `az104-backup` (Daily 12:00 AM Eastern, instant restore 2 days), VM backup + Backup now | `cli/task3-vm-backup.sh` |
| 4 | Storage account + diagnostic setting `LogsAndMetricsToStorage`, reviewed backup job details | `cli/task4-monitor-backup.sh` |
| 5 | DR vault `az104-rsv-region2` in West US (CLI) + Azure Site Recovery replication (portal) | `cli/task5-dr-vault.sh` |

## Key concepts

- **Recovery Services vault** – stores backups; must be in the same region as the protected VM.
- **Backup policy** – schedule + retention + instant restore snapshots.
- **Soft delete** – deleted backup data stays recoverable for 14 days (ransomware protection).
- **Diagnostic settings** – send backup and ASR logs to storage or Log Analytics.
- **Azure Site Recovery** – replicates a VM to another region; RTO/RPO define recovery speed and data loss.

## Real-world issues I hit

- **Azure Policy blocked vault creation** – `RequestDisallowedByPolicy` (`XLabs_Lab_Sub_Recovery_DenyImmutability`). Fixed with `--immutability-state Disabled` after reading the policy expression in the error.
- **`BMSUserErrorInvalidPolicyInput`** – backup schedule and retention times must match; fixed with `jq`.
- **`Could not resolve host`** – missing `raw.` in the GitHub URL; verified downloads with `ls -l`.

## Skills demonstrated

Azure CLI · Bash · ARM templates · Azure Backup · Recovery Services vault · Azure Site Recovery · Azure Policy troubleshooting · jq · Git/GitHub
