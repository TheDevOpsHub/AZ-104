# 3. Deploy and manage Azure compute resources (20-25%)

Previous: [Storage](02-storage.md) · [Back to the guide](../README.md) · Next: [Networking](04-networking.md)

## Key ideas

- **ARM templates** (JSON) and **Bicep** describe the same resources. Bicep is easier to read. You must be able to read and change both.
- The default deployment mode is **incremental**: resources that are not in the template stay as they are.
- A VM that is only shut down inside the OS still costs money. **Deallocate** it to stop the compute charge.

## Templates

| Task | Command |
| --- | --- |
| Preview changes | `az deployment group what-if` |
| Deploy to a resource group | `az deployment group create` |
| Deploy to a subscription | `az deployment sub create` |
| Export a resource group to JSON | `az group export` |
| JSON to Bicep | `az bicep decompile` |
| Bicep to JSON | `az bicep build` |

- Incremental mode works per **resource**, not per property. If you leave out a property of an existing resource, it usually goes back to its default value.
- Complete mode deletes resources that are not in the template. Microsoft no longer recommends it. Use **deployment stacks**.
- Decompiled Bicep often needs manual changes.

Source: [Deployment modes](https://learn.microsoft.com/en-us/azure/azure-resource-manager/templates/deployment-modes)

## Availability set, zone or scale set

| | Availability set | Availability zones | Virtual Machine Scale Set (Flexible) |
| --- | --- | --- | --- |
| Protects from | Rack failure and planned maintenance | Failure of a whole zone | Both, and it can add or remove VMs |
| How | Up to 3 fault domains and 20 update domains | Separate power, cooling and network | Spreads VMs over zones or fault domains |
| Autoscale | No | No | Yes |
| SLA | 99.95% with two or more VMs | See scale set | 99.95% over fault domains, 99.99% over more than one zone |

- Microsoft recommends **Flexible** orchestration for scale sets. It can mix Linux and Windows.
- VMs in a Flexible scale set have no default outbound access. Add an explicit method, for example NAT Gateway.

Sources: [Availability sets](https://learn.microsoft.com/en-us/azure/virtual-machines/availability-set-overview), [orchestration modes](https://learn.microsoft.com/en-us/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-orchestration-modes)

## Disk encryption

| | Server-side encryption | Encryption at host | Azure Disk Encryption |
| --- | --- | --- | --- |
| On by default | Yes, always | No | No |
| Temp disk and caches | No | Yes | Yes |
| Uses the VM's CPU | No | No | Yes |
| Status | Current | **Recommended for new VMs** | Retires September 15, 2028 |

For encryption at host you register the feature `EncryptionAtHost` in the subscription first. An existing VM must be deallocated before you turn it on.

Source: [Disk encryption](https://learn.microsoft.com/en-us/azure/virtual-machines/disk-encryption-overview)

## Containers: which service

| | Container Instances | Container Apps | App Service (container) |
| --- | --- | --- | --- |
| Best for | One simple container, short jobs | Microservices, events, jobs | Web apps and APIs |
| Scaling | No. Create more instances yourself | Automatic with KEDA. Can go to zero | By App Service plan |
| Traffic split between revisions | No | Yes | With deployment slots |

- Container Apps: the default minimum is 0 replicas and the default maximum is 10. Set the minimum to 1 to keep one always running.
- Container Instances restart policy: `Always` (default), `OnFailure`, `Never`.
- Container Registry: **geo-replication and private endpoints need Premium**. Prefer a managed identity over the admin user.

Sources: [Compare container options](https://learn.microsoft.com/en-us/azure/container-apps/compare-options), [registry SKUs](https://learn.microsoft.com/en-us/azure/container-registry/container-registry-skus)

## App Service plan features

| Feature | Lowest tier |
| --- | --- |
| Custom domain | A paid tier (not Free) |
| Free managed certificate, own certificate | Basic |
| Backup | Basic |
| Manual scale out, virtual network integration | Basic |
| Autoscale with rules, deployment slots | Standard |
| Automatic scaling (by traffic) | Premium v2 |

- **Scale up** changes the tier or size. **Scale out** adds instances. Both affect all apps in the plan.
- Virtual network integration is for **outbound** traffic only. For private **inbound** traffic use a private endpoint.
- In a slot swap, app settings move with the app unless you mark them as slot settings. Custom domains, scale settings and managed identities do not move.
- Automatic backups are hourly and kept for 30 days. Custom backups have a 10 GB limit.
- For a custom domain, use a CNAME for a subdomain and an A record for the root domain. A TXT record `asuid` proves that you own it.

Sources: [scaling](https://learn.microsoft.com/en-us/azure/app-service/manage-automatic-scaling), [slots](https://learn.microsoft.com/en-us/azure/app-service/deploy-staging-slots), [backup](https://learn.microsoft.com/en-us/azure/app-service/manage-backup)

## Common traps

- **Resizing a running VM restarts it.** Sometimes you must deallocate it first, when the new size is not on the current hardware.
- You cannot change the fault or update domains of an availability set after you create it.
- To move a VM to another **region**, use Azure Resource Mover or Site Recovery. A normal resource move does not change the region.
- Ultra Disk and Premium SSD v2 cannot be OS disks.
- A free managed certificate does not support wildcard names.
- New subscriptions have restrictions for old VM sizes such as B1s. Pick a current size.

## Commands

```bash
# Preview, then deploy a Bicep file
az deployment group what-if --resource-group rg-demo --template-file main.bicep
az deployment group create  --resource-group rg-demo --template-file main.bicep

# Which sizes can this VM change to?
az vm list-vm-resize-options --resource-group rg-demo --name vm1 --output table
az vm resize --resource-group rg-demo --name vm1 --size Standard_B2als_v2

# Stop the compute charge
az vm deallocate --resource-group rg-demo --name vm1

# Create and swap a deployment slot
az webapp deployment slot create --resource-group rg-demo --name "<app>" --slot staging
az webapp deployment slot swap   --resource-group rg-demo --name "<app>" --slot staging
```

Practise: [Lab 4](../labs/lab-04-virtual-machine.md), [Lab 5](../labs/lab-05-containers.md) · [Questions](../practice-questions.md#3-compute)
