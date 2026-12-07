# AZ-104 Lab 10 – Implement Data Protection (CLI)

Azure Backup and Site Recovery completed with **Azure CLI** (`cli/` folder).

## Tasks
1. VM deployed from ARM template (East US)
2. Recovery Services vault `az104-rsv-region1`
3. Backup policy `az104-backup` + VM backup
4. Diagnostic settings to storage account
5. DR vault in West US + Site Recovery replication

## Real-world issues
- **Azure Policy** blocked vault creation → fixed with `--immutability-state Disabled`
- **Backup policy format error** → schedule and retention times must match (fixed with `jq`)

## Skills
Azure CLI · Bash · Azure Backup · Site Recovery · Azure Policy · Git
