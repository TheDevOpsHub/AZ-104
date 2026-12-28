# AZ-104 practice questions

20 original questions, four for each exam domain. They are **not** real exam questions. They test the ideas behind the [exam outline](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-104).

How to use them: answer first, then open the explanation. If you are wrong, read the note for that domain and do the lab.

**Jump to:** [Identity](#1-identity-and-governance) · [Storage](#2-storage) · [Compute](#3-compute) · [Networking](#4-networking) · [Monitoring](#5-monitoring-and-backup)

## 1. Identity and governance

### Question 1

Mai has the Contributor role on the subscription. She creates a VM without problems. Then she tries to give a colleague the Reader role on that VM, and it fails. You want her to assign roles in one resource group only. What should you do?

- A. Give Mai the Global Administrator role in Microsoft Entra ID
- B. Give Mai the Role Based Access Control Administrator role on the resource group
- C. Give Mai the Owner role on the subscription
- D. Remove the locks on the VM

<details>
<summary>Answer</summary>

**B.** Contributor can manage resources, but cannot assign roles. Role Based Access Control Administrator can assign roles, and the scope is only one resource group.

A is an Entra role. It does not manage Azure resources by default. C works, but gives too much access. D is wrong because locks are not the reason.

[Azure roles](https://learn.microsoft.com/en-us/azure/role-based-access-control/rbac-and-directory-admin-roles)

</details>

### Question 2

All resource groups have the tag `costcenter`. The finance team says that the cost report shows many resources without this tag. New and existing resources must get the tag from their resource group. What do you need?

- A. Nothing. Resources inherit the tag after 24 hours
- B. A policy with the `audit` effect
- C. A policy with the `modify` effect, and a remediation task
- D. A CanNotDelete lock on each resource group

<details>
<summary>Answer</summary>

**C.** Resources do not inherit tags. A `modify` policy adds the tag to new and updated resources. The remediation task fixes the existing ones. The assignment needs a managed identity to do this.

B only reports the problem.

[Remediate resources](https://learn.microsoft.com/en-us/azure/governance/policy/how-to/remediate-resources)

</details>

### Question 3

You move a storage account from `rg-old` to `rg-new` in another subscription of the same tenant. The account is in West Europe, and `rg-new` is in North Europe. A user had the Reader role directly on the storage account. What is true after the move?

- A. The account is in West Europe, and you must assign the role again
- B. The account is in North Europe, and the user still has the role
- C. The account is in North Europe, and you must assign the role again
- D. The move fails, because the regions are different

<details>
<summary>Answer</summary>

**A.** A move changes the resource group or subscription, never the region. Role assignments directly on the resource do not move. You must create them again.

[Move resources](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/move-resource-group-and-subscription)

</details>

### Question 4

You create a monthly budget of 100 USD for a test subscription, with an alert at 100%. On day 20 the cost reaches 100 USD. What happens to the running VMs?

- A. They are deallocated
- B. The subscription is disabled
- C. They keep running, but nobody can create new VMs
- D. They keep running, and an alert is sent

<details>
<summary>Answer</summary>

**D.** A budget only informs you. It does not stop resources. If you want an action, connect the budget to an action group that starts your own automation.

[Budgets](https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets)

</details>

## 2. Storage

### Question 5

A company needs its blobs to survive the loss of one zone **and** the loss of the whole region. An app must read from the second region at any time, also when there is no failover. Which redundancy do you choose?

- A. ZRS
- B. GRS
- C. GZRS
- D. RA-GZRS

<details>
<summary>Answer</summary>

**D.** GZRS copies data over zones in the primary region and also to a second region. The "RA" part gives read access to the second region all the time.

With C, you can read there only after a failover. B does not use zones. A has no second region.

[Redundancy](https://learn.microsoft.com/en-us/azure/storage/common/storage-redundancy)

</details>

### Question 6

A partner needs to upload files to one container for 30 days. You must be able to stop the access earlier, without a change to the account keys. What do you create?

- A. A service SAS that uses a stored access policy
- B. An account SAS that expires in 30 days
- C. A user delegation SAS that uses a stored access policy
- D. Send the second access key to the partner

<details>
<summary>Answer</summary>

**A.** A stored access policy lets you change or cancel a service SAS later.

B and C do not support stored access policies. D gives full access to the whole account.

[SAS overview](https://learn.microsoft.com/en-us/azure/storage/common/storage-sas-overview)

</details>

### Question 7

A lifecycle rule moved a report to the archive tier four months ago. An auditor needs it today. What is correct?

- A. Read it directly. Archive is only slower
- B. Create a lifecycle rule that moves it back to hot
- C. Change its tier to hot, wait for hours, and pay an early deletion fee
- D. Change the redundancy to ZRS, then read it

<details>
<summary>Answer</summary>

**C.** Archive is offline. You must rehydrate the blob first, and this can take up to 15 hours. Archive has a minimum of 180 days, so after four months there is an early deletion fee.

Lifecycle rules cannot rehydrate blobs. ZRS does not support archive.

[Access tiers](https://learn.microsoft.com/en-us/azure/storage/blobs/access-tiers-overview)

</details>

### Question 8

You are Owner of a storage account. In the portal, you switch the container view to **Microsoft Entra user account** and see an error that you have no permission to list the blobs. What is the best fix?

- A. Assign yourself Storage Blob Data Reader
- B. Assign yourself Contributor
- C. Create a new container
- D. Allow anonymous access to blobs

<details>
<summary>Answer</summary>

**A.** Owner and Contributor manage the account, but they do not include the blob data permissions for Entra ID. You need a data role.

[Assign a role for blob data](https://learn.microsoft.com/en-us/azure/storage/blobs/assign-azure-role-data-access)

</details>

## 3. Compute

### Question 9

A resource group has a VM and a storage account. You deploy a Bicep file that contains only a virtual network, with default settings. What is the result?

- A. Only the network exists
- B. The deployment fails, because the file does not contain the VM
- C. The VM, the storage account and the network exist
- D. The VM is deallocated

<details>
<summary>Answer</summary>

**C.** The default mode is incremental. Azure does not touch resources that are not in the file.

A describes complete mode, which Microsoft no longer recommends. To manage and delete resources as one group, use a deployment stack.

[Deployment modes](https://learn.microsoft.com/en-us/azure/azure-resource-manager/templates/deployment-modes)

</details>

### Question 10

A security rule says: the temp disks and disk caches of all new VMs must be encrypted. The solution must not use the CPU of the VM and must not be close to retirement. What do you use?

- A. Azure Disk Encryption
- B. Server-side encryption with default settings
- C. Encryption at host
- D. A Key Vault firewall

<details>
<summary>Answer</summary>

**C.** Encryption at host covers temp disks, caches and the data that goes to storage. The host does the work, not the VM.

A uses the CPU of the VM and retires on September 15, 2028. B does not cover temp disks and caches.

[Disk encryption](https://learn.microsoft.com/en-us/azure/virtual-machines/disk-encryption-overview)

</details>

### Question 11

A web app runs on the Basic tier. The team wants to test a new version with real settings and then switch without downtime. What is the first step?

- A. Add a deployment slot now
- B. Create a custom backup
- C. Scale out the plan to three instances
- D. Scale up the plan to Standard or higher

<details>
<summary>Answer</summary>

**D.** Deployment slots need the Standard tier or higher. After the scale up, create a staging slot, test it, and swap.

[Deployment slots](https://learn.microsoft.com/en-us/azure/app-service/deploy-staging-slots)

</details>

### Question 12

You need to run a container that reads messages from a queue. When the queue is empty, no container should run. When there are many messages, up to 20 copies should run. You do not want to manage Kubernetes. What fits best?

- A. Azure Container Instances with restart policy `Always`
- B. Azure Container Apps with a queue scale rule
- C. A VM with Docker
- D. Azure Container Registry with the Premium SKU

<details>
<summary>Answer</summary>

**B.** Container Apps can scale on events with KEDA, and it can go to zero. Set the maximum to 20 replicas, because the default is 10.

A has no scaling. C needs a lot of work. D only stores images.

[Scaling in Container Apps](https://learn.microsoft.com/en-us/azure/container-apps/scale-app)

</details>

## 4. Networking

### Question 13

`vnet-a` is peered with `vnet-hub`. `vnet-b` is also peered with `vnet-hub`. There is no gateway or firewall. A VM in `vnet-a` cannot reach a VM in `vnet-b`. What is the simplest fix?

- A. Add a peering between `vnet-a` and `vnet-b`
- B. Change the NSG priority to 100 on both sides
- C. Give both networks the same address range
- D. Link both networks to one private DNS zone

<details>
<summary>Answer</summary>

**A.** Peering is not transitive, so traffic does not pass through the hub by itself. A direct peering connects the two networks.

C makes peering impossible. D helps only with names, not with the connection.

[Peering](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-network-peering-overview)

</details>

### Question 14

The subnet NSG allows inbound TCP 443. The network interface NSG has only the default rules. A user on the internet cannot open the website. The VM has a Standard public IP. Why?

- A. The subnet NSG is processed last and denies the traffic
- B. NSGs are stateless, so the reply is blocked
- C. A Standard public IP does not support HTTPS
- D. The network interface NSG denies the traffic

<details>
<summary>Answer</summary>

**D.** Inbound traffic must pass the subnet NSG and then the network interface NSG. The default rules of the second one deny traffic from the internet. Add a rule there, or remove the NSG from the interface.

[How NSGs work](https://learn.microsoft.com/en-us/azure/virtual-network/network-security-group-how-it-works)

</details>

### Question 15

Servers in your office connect to Azure with a VPN. They must reach a storage account through a private IP address, and the public endpoint must be closed. What do you need?

- A. A service endpoint for `Microsoft.Storage`
- B. A private endpoint, and DNS that returns the private IP address
- C. A route table with next hop `Internet`
- D. A storage firewall rule for the office's private IP range

<details>
<summary>Answer</summary>

**B.** A private endpoint gives the storage account a private IP in your network, and on-premises clients can use it over VPN. DNS must point the storage name to this private IP.

Service endpoints work only from Azure subnets. Storage firewall IP rules accept only public IP addresses.

[Private endpoints](https://learn.microsoft.com/en-us/azure/private-link/private-endpoint-overview)

</details>

### Question 16

You create a new virtual network in the portal and add a VM without a public IP. The VM cannot download updates from the internet. In an old network, the same setup worked. What is the reason, and what is a good fix?

- A. The NSG blocks outbound traffic by default. Add an outbound rule
- B. DNS does not work without a private DNS zone
- C. The VM needs a Basic public IP
- D. The new subnet is private. Add a NAT Gateway to the subnet

<details>
<summary>Answer</summary>

**D.** New subnets are private by default, so there is no hidden outbound access. Use an explicit method, for example NAT Gateway.

A is wrong because the default NSG rules allow outbound internet traffic. C is wrong because Basic public IPs are retired.

[Default outbound access](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access)

</details>

## 5. Monitoring and backup

### Question 17

Someone deleted a VM 40 days ago. You need to know who did it. There was no special monitoring setup. Where do you look?

- A. The activity log
- B. The resource logs of the VM
- C. The metrics of the VM
- D. You cannot find out, because the data is gone

<details>
<summary>Answer</summary>

**A.** Azure records control plane actions in the activity log by default and keeps them for 90 days. For a longer time, send the log to a Log Analytics workspace or a storage account.

[Activity log](https://learn.microsoft.com/en-us/azure/azure-monitor/fundamentals/activity-log)

</details>

### Question 18

You have 30 alert rules for production. Every Sunday from 01:00 to 03:00 there is maintenance. In this time nobody should get messages, but the alerts should still be recorded. What do you do?

- A. Disable the 30 rules every Sunday
- B. Delete the action group before the maintenance
- C. Create one alert processing rule with a weekly schedule that suppresses notifications
- D. Increase the thresholds of all rules

<details>
<summary>Answer</summary>

**C.** An alert processing rule can remove the action groups from fired alerts on a schedule. The alerts still fire, and you can see them later.

[Alert processing rules](https://learn.microsoft.com/en-us/azure/azure-monitor/alerts/alerts-processing-rules)

</details>

### Question 19

You must protect three things: an Azure VM, a file share in Azure Files, and block blobs. Which vaults do you need?

- A. One Recovery Services vault for everything
- B. One Backup vault for everything
- C. A Recovery Services vault for the VM and the file share, and a Backup vault for the blobs
- D. A Backup vault for the VM, and a Recovery Services vault for the file share and the blobs

<details>
<summary>Answer</summary>

**C.** Azure VMs and Azure Files use a Recovery Services vault. Azure Blobs use a Backup vault.

[Supported vaults](https://learn.microsoft.com/en-us/azure/backup/backup-azure-backup-faq)

</details>

### Question 20

Your company must continue to work if a whole Azure region is down. The VMs should start in another region within a short time, with only minutes of lost data. You also want to test this without an effect on production. What do you use?

- A. Azure Backup with a daily policy, and a restore test
- B. Snapshots of the disks every Sunday
- C. An availability set, and a restart of the VMs
- D. Azure Site Recovery, and a test failover to an isolated network

<details>
<summary>Answer</summary>

**D.** Site Recovery replicates the VMs all the time and creates a crash-consistent recovery point every five minutes. A test failover does not affect production when you use an isolated network.

A can lose up to one day of data. C protects only inside one datacenter.

[Site Recovery test failover](https://learn.microsoft.com/en-us/azure/site-recovery/azure-to-azure-tutorial-dr-drill)

</details>
