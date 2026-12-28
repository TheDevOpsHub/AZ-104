# Azure changes and retirements for AZ-104

Old courses and blog posts often describe services that are retired. This page lists the changes that matter for AZ-104.

Every date comes from the linked Microsoft page. Checked on 2026-12-28.

## Identity and governance

| Change | Date | What to know | Source |
| --- | --- | --- | --- |
| Azure AD is now Microsoft Entra ID | - | Same service, new name | [New name](https://learn.microsoft.com/en-us/entra/fundamentals/new-name) |
| MFA is required for admin portals (phase 1) | From October 2024 | Azure portal, Entra admin center, Intune admin center. Rolled out step by step | [Mandatory MFA](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-mandatory-multifactor-authentication) |
| MFA is required for tools (phase 2) | From October 1, 2025 | Create, update and delete with Azure CLI, Azure PowerShell, the mobile app, IaC tools and REST API. Read operations do not need it. Managed identities and service principals are not affected | [Mandatory MFA](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-mandatory-multifactor-authentication) |
| Classic administrator roles retired | August 31, 2024. Fully retired as of May 2026 | No more Co-Administrator or Service Administrator. Use Azure RBAC | [Classic administrators](https://learn.microsoft.com/en-us/azure/role-based-access-control/classic-administrators) |
| Azure Blueprints retires | January 31, 2027. The phased retirement began on July 31, 2026 | Use deployment stacks and template specs | [Blueprints](https://learn.microsoft.com/en-us/azure/governance/blueprints/overview) |
| AzureRM PowerShell module deprecated | February 29, 2024 | Use the `Az` module | [AzureRM](https://learn.microsoft.com/en-us/powershell/azure/azurerm-retirement-overview) |
| AzureAD and MSOnline PowerShell modules deprecated | March 30, 2024 | Use Microsoft Graph PowerShell | [Module overview](https://learn.microsoft.com/en-us/powershell/azure/active-directory/overview) |
| Azure AD Graph API: extended access ended | August 31, 2025 | Use Microsoft Graph | [Azure AD Graph](https://learn.microsoft.com/en-us/graph/migrate-azure-ad-graph-overview) |

## Storage

| Change | Date | What to know | Source |
| --- | --- | --- | --- |
| Classic (ASM) storage accounts retired | August 31, 2024 | Only Azure Resource Manager accounts remain | [Storage accounts](https://learn.microsoft.com/en-us/azure/storage/common/storage-account-overview) |
| Blob Storage stops TLS 1.0 and 1.1 | February 3, 2026 | TLS 1.2 is the minimum version | [Migrate to TLS 1.2](https://learn.microsoft.com/en-us/azure/storage/common/transport-layer-security-configure-migrate-to-tls2) |
| General-purpose v1 accounts: retirement date | October 13, 2026 | Remaining accounts are moved to general-purpose v2. You cannot go back to v1 | [Upgrade to v2](https://learn.microsoft.com/en-us/azure/storage/common/storage-account-upgrade) |
| Smart tier for blobs | Generally available | Moves blobs between hot, cool and cold by usage. Needs a zone-redundant account | [Smart tier](https://learn.microsoft.com/en-us/azure/storage/blobs/access-tiers-smart) |
| Azure Files works with cloud-only Entra identities | Generally available in Q2 2026 | SMB shares no longer need Active Directory or hybrid sync for identity-based access | [What's new in Azure Files](https://learn.microsoft.com/en-us/azure/storage/files/files-whats-new) |

## Compute

| Change | Date | What to know | Source |
| --- | --- | --- | --- |
| Unmanaged disks retired | March 31, 2026 | VMs with unmanaged disks cannot start. Use managed disks | [Unmanaged disks](https://learn.microsoft.com/en-us/azure/virtual-machines/unmanaged-disks-deprecation) |
| Azure Disk Encryption retires | September 15, 2028 | Use encryption at host for new VMs. The exam outline now names encryption at host | [Disk encryption](https://learn.microsoft.com/en-us/azure/virtual-machines/disk-encryption-overview) |
| Standard HDD as an OS disk retires | September 8, 2028 | Azure converts them to Standard SSD after that date | [HDD OS disks](https://learn.microsoft.com/en-us/azure/virtual-machines/disks-hdd-os-retirement) |
| B-series v1 VM sizes retire (for example B1s) | November 15, 2028 | New subscriptions have restrictions when they deploy them. Use v2 sizes, for example B2ats v2 | [VM size retirements](https://learn.microsoft.com/en-us/azure/virtual-machines/sizes/lifecycle/retirements-and-capacity-restrictions) |
| Flexible orchestration for scale sets | - | It is the recommended mode | [Orchestration modes](https://learn.microsoft.com/en-us/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-orchestration-modes) |
| Complete deployment mode | Will be gradually deprecated | Use deployment stacks to delete resources that are no longer in the template | [Deployment modes](https://learn.microsoft.com/en-us/azure/azure-resource-manager/templates/deployment-modes) |
| App Service custom backup stops saving linked databases | March 31, 2028 | Back up the database with its own tool | [App Service backup](https://learn.microsoft.com/en-us/azure/app-service/manage-backup) |

## Networking

| Change | Date | What to know | Source |
| --- | --- | --- | --- |
| Basic SKU public IP retired | September 30, 2025 | Use Standard. Existing ones may still work, without support or SLA | [Basic public IP](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/public-ip-basic-upgrade-guidance) |
| Basic Load Balancer retired | September 30, 2025 | Use Standard | [Basic Load Balancer](https://learn.microsoft.com/en-us/azure/load-balancer/load-balancer-basic-upgrade-guidance) |
| New virtual networks use private subnets by default | API versions released after March 31, 2026 | VMs need an explicit outbound method: NAT Gateway, a public IP, or load balancer outbound rules. Existing networks do not change | [Default outbound access](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access) |
| Application Gateway v1 retired | April 28, 2026 | Use v2 | [Application Gateway v1](https://learn.microsoft.com/en-us/azure/application-gateway/v1-retirement) |
| VPN Gateway Standard and High Performance SKUs deprecated | June 30, 2026 | Use the newer SKUs that support availability zones | [Legacy VPN SKUs](https://learn.microsoft.com/en-us/azure/vpn-gateway/vpn-gateway-about-skus-legacy) |
| NSG flow logs retire | September 30, 2027 | You cannot create new ones now. Use virtual network flow logs | [NSG flow logs](https://learn.microsoft.com/en-us/azure/network-watcher/nsg-flow-logs-overview) |
| Bastion Developer SKU | - | Free, for dev and test. One VM at a time, no peering, only in some regions | [Bastion SKUs](https://learn.microsoft.com/en-us/azure/bastion/bastion-sku-comparison) |

## Monitoring and backup

| Change | Date | What to know | Source |
| --- | --- | --- | --- |
| Log Analytics agent (MMA) retired | August 31, 2024 | After March 2, 2026 its uploads can stop at any time. Use Azure Monitor Agent | [Agent migration](https://learn.microsoft.com/en-us/azure/azure-monitor/agents/azure-monitor-agent-migration) |
| VM insights Map and Dependency Agent retire | June 30, 2028 | Do not enable them for new VMs | [Map retirement](https://learn.microsoft.com/en-us/azure/azure-monitor/vm/vminsights-maps-retirement) |
| Connection monitor (classic) | No longer available | Use the current Connection monitor | [Connection monitor](https://learn.microsoft.com/en-us/azure/network-watcher/connection-monitor-overview) |
| Classic alerts for Azure Backup deprecated | March 31, 2026 | Use Azure Monitor alerts | [Backup monitoring](https://learn.microsoft.com/en-us/azure/backup/monitoring-and-alerts-overview) |
| Soft delete is enforced for vaults | Backup vaults: generally available in November 2026 | You cannot turn it off in public regions. Default 14 days, up to 180 | [Secure by default](https://learn.microsoft.com/en-us/azure/backup/secure-by-default) |
| Cross-subscription backup for Azure VMs | Generally available in November 2026 | A new option, so older notes do not mention it | [What's new in Azure Backup](https://learn.microsoft.com/en-us/azure/backup/whats-new) |
| Azure Update Manager | - | One service to patch Azure, on-premises and other cloud machines | [Update Manager](https://learn.microsoft.com/en-us/azure/update-manager/overview) |

## How to keep up

- [Azure updates](https://azure.microsoft.com/en-us/updates) lists new features and retirements.
- The change log at the end of the [study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-104) shows changes in the exam.
