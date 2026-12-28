# 5. Monitor and maintain Azure resources (10-15%)

Previous: [Networking](04-networking.md) · [Back to the guide](../README.md) · Next: [Azure changes](azure-changes-and-retirements.md)

## Key ideas

- **Metrics** are numbers over time. **Logs** are records that you query with KQL.
- Azure collects some data for you. For the rest you must create a **diagnostic setting** or a **data collection rule**.
- **Backup** protects data. **Site Recovery** keeps the service running in another place. Most companies need both.

## What is collected, and for how long

| Data | Collected by default | Kept |
| --- | --- | --- |
| Platform metrics | Yes | 93 days. One chart shows up to 30 days |
| Activity log (who did what in Azure) | Yes | 90 days |
| Resource logs | **No**. Create a diagnostic setting | Depends on the destination |
| Logs and metrics inside the VM | **No**. Use Azure Monitor Agent and a data collection rule | Depends on the destination |
| Log Analytics tables | - | 30 days by default for most tables. Up to 2 years for analytics, 12 years in total |

A diagnostic setting can send data to a Log Analytics workspace, a storage account or an event hub.

Sources: [metrics](https://learn.microsoft.com/en-us/azure/azure-monitor/metrics/data-platform-metrics), [activity log](https://learn.microsoft.com/en-us/azure/azure-monitor/fundamentals/activity-log), [diagnostic settings](https://learn.microsoft.com/en-us/azure/azure-monitor/data-collection/diagnostic-settings), [log retention](https://learn.microsoft.com/en-us/azure/azure-monitor/logs/data-retention-configure)

## Alerts

| Part | Job |
| --- | --- |
| **Alert rule** | Decides **when** an alert fires |
| **Action group** | Decides **who** is told and **what** runs: email, SMS, webhook, function |
| **Alert processing rule** | Changes alerts that already fired: remove or add action groups, for example during maintenance |

| You want to know | Alert type |
| --- | --- |
| CPU is over 80% | Metric alert |
| An error text appears in the logs | Log search alert |
| Someone deleted a VM, or there is a service health problem | Activity log alert |

One alert rule can have up to five action groups. Alerts are kept for 30 days.

Source: [Alert types](https://learn.microsoft.com/en-us/azure/azure-monitor/alerts/alerts-types)

## Network Watcher: which tool

| Problem | Tool |
| --- | --- |
| Is this packet allowed? Which rule decides? | IP flow verify |
| Where does the traffic go? | Next hop |
| Can this VM reach that address now? | Connection troubleshoot |
| Watch latency and packet loss all the time | Connection monitor |
| See the real content of packets | Packet capture |
| Record all flows of a network | Virtual network flow logs |

Source: [Network Watcher](https://learn.microsoft.com/en-us/azure/network-watcher/network-watcher-overview)

## Backup or Site Recovery

| | Azure Backup | Azure Site Recovery |
| --- | --- | --- |
| Protects from | Deleted, broken or encrypted data | Loss of a zone or region |
| How | Recovery points on a schedule | Continuous replication |
| Recovery points | By policy: daily, or every 4 hours or more with the Enhanced policy | Crash-consistent, every 5 minutes |
| You get back | A file, a disk or a VM | A running VM in the other location |

## Recovery Services vault or Backup vault

| Recovery Services vault | Backup vault |
| --- | --- |
| Azure VMs | Azure Blobs |
| SQL Server and SAP HANA in Azure VMs | Azure Disks |
| Azure Files | Azure Database for PostgreSQL |
| On-premises servers (MARS, MABS, DPM) | Azure Kubernetes Service |
| Azure Site Recovery | |

- For VM backup, the vault must be in the **same region** as the VM.
- Choose the storage redundancy **before** the first backup. After that you cannot change it. The default is geo-redundant.
- Soft delete is always on in public regions: 14 days by default and free for those days, up to 180 days.

Sources: [support matrix](https://learn.microsoft.com/en-us/azure/backup/backup-support-matrix), [vault setup](https://learn.microsoft.com/en-us/azure/backup/backup-create-recovery-services-vault), [soft delete](https://learn.microsoft.com/en-us/azure/backup/secure-by-default)

## Failover steps with Site Recovery

1. Run a **test failover** to an isolated network. It does not affect production. Do it at least every 180 days.
2. Run the **failover**. Choose a recovery point. "Latest" gives the smallest data loss. "Latest processed" is faster.
3. Check the VM, then **commit**. After that you cannot choose another recovery point.
4. **Reprotect**, so the VM replicates back. Then you can fail back.

Source: [Run a failover](https://learn.microsoft.com/en-us/azure/site-recovery/site-recovery-failover)

## Common traps

- The Log Analytics agent (MMA) is retired. Answers with "install the Log Analytics agent" are old.
- To stop messages during maintenance, use an **alert processing rule**. Do not disable the alert rules.
- A **CanNotDelete lock** on the resource group that Azure Backup creates makes backups fail.
- Linux VM backups are file-consistent. Application-consistent backups need your own scripts.
- Backup reports need a Log Analytics workspace and diagnostic settings on the vault.
- An Enhanced backup policy cannot go back to Standard.

## Commands

```bash
# Read the average CPU of a VM
az monitor metrics list --resource "<vm-resource-id>" \
  --metric "Percentage CPU" --aggregation Average --interval PT5M --output table

# Start a VM backup now
az backup protection backup-now --resource-group rg-demo --vault-name rsv-demo \
  --container-name vm1 --item-name vm1 \
  --backup-management-type AzureIaasVM --retain-until 31-01-2027
```

```kusto
// Who deleted something in the last day?
AzureActivity
| where TimeGenerated > ago(1d)
| where OperationNameValue endswith "/delete"
| project TimeGenerated, Caller, OperationNameValue, ResourceGroup
| order by TimeGenerated desc
```

Practise: [Lab 6](../labs/lab-06-monitor-and-backup.md) · [Questions](../practice-questions.md#5-monitoring-and-backup)
