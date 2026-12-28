# Lab 6: Alerts and VM backup

**Goal:** get an email when the CPU is high, and make a backup of a VM.

**Cost:** you pay for the VM from [lab 4](lab-04-virtual-machine.md) while it exists, and for one protected VM in Azure Backup. Do the cleanup on the same day.

Commands were checked for syntax, not deployed. See the [lab guide](README.md).

## 1. Prepare

Finish lab 4 first, and do not delete the VM. It must be running.

```bash
RG=rg-az104-lab4
VM_ID=$(az vm show --resource-group $RG --name vm-lab --query id --output tsv)
EMAIL="<your-email>"
```

## 2. Create an action group and an alert

```bash
az monitor action-group create --resource-group $RG --name ag-lab \
  --short-name aglab --action email me $EMAIL

az monitor metrics alert create --resource-group $RG --name cpu-high \
  --scopes "$VM_ID" \
  --condition "avg Percentage CPU > 70" \
  --window-size 5m --evaluation-frequency 1m \
  --action ag-lab --description "CPU is over 70%"
```

Make the CPU busy for ten minutes:

```bash
VM_IP=$(az vm show --resource-group $RG --name vm-lab --show-details --query publicIps --output tsv)
ssh -i ./lab4-key azureuser@$VM_IP "timeout 600 sh -c 'yes > /dev/null & yes > /dev/null & wait'"
```

**Expected result:** an email after some minutes, and a second email when the alert is resolved. Also look at **Monitor > Alerts** in the portal.

## 3. Read the metric

```bash
az monitor metrics list --resource "$VM_ID" --metric "Percentage CPU" \
  --aggregation Average --interval PT1M --output table
```

## 4. Back up the VM

Set the redundancy before the first backup. You cannot change it later.

```bash
VAULT=rsv-az104-lab6
az backup vault create --resource-group $RG --name $VAULT --location eastus
az backup vault backup-properties set --resource-group $RG --name $VAULT \
  --backup-storage-redundancy LocallyRedundant

az backup protection enable-for-vm --resource-group $RG --vault-name $VAULT \
  --vm vm-lab --policy-name DefaultPolicy

# Keep this backup for a short time (format: day-month-year)
RETAIN=$(date -u -d "+7 days" '+%d-%m-%Y')
az backup protection backup-now --resource-group $RG --vault-name $VAULT \
  --container-name vm-lab --item-name vm-lab \
  --backup-management-type AzureIaasVM --retain-until $RETAIN

az backup job list --resource-group $RG --vault-name $VAULT --output table
```

The first backup can take a long time. Then list the recovery points:

```bash
az backup recoverypoint list --resource-group $RG --vault-name $VAULT \
  --container-name vm-lab --item-name vm-lab \
  --backup-management-type AzureIaasVM --output table
```

In the portal, open the backup item and look at **Restore VM** and **File Recovery**. Read the options, but you do not have to start a restore.

## Check yourself

- You plan maintenance and want no emails for two hours. What do you create?
- Can this vault protect a VM in another region?
- Which vault type do you need for Azure Blobs?

<details>
<summary>Answers</summary>

- An alert processing rule that suppresses notifications.
- No. The vault and the VM must be in the same region.
- A Backup vault.

</details>

## Clean up

Stop the protection first. A vault with active backup items blocks the delete.

```bash
az backup protection disable --resource-group $RG --vault-name $VAULT \
  --container-name vm-lab --item-name vm-lab \
  --backup-management-type AzureIaasVM --delete-backup-data true --yes

az backup vault delete --resource-group $RG --name $VAULT --yes
az group delete --name $RG --yes
rm lab4-key lab4-key.pub
```

Soft delete is always on, so Azure keeps the deleted backup data for 14 days without cost. You cannot skip this time. If the vault delete fails, read [Delete a Recovery Services vault](https://learn.microsoft.com/en-us/azure/backup/backup-azure-delete-vault).

Azure Backup may also create a resource group with a name that starts with `AzureBackupRG`. Delete it if it is still there.
