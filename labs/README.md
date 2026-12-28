# AZ-104 labs

Six small labs. Each one covers skills from the exam outline and takes about one hour.

> **Please read:** command names and options were checked against the Azure CLI help, and Bicep names against the template reference. Nothing was **deployed** to a real subscription. Read each command before you run it. If something does not work, please open an issue.

| Lab | Exam domain | Main cost |
| --- | --- | --- |
| [1. Tags, policy, locks and roles](lab-01-governance.md) | Identity and governance | None |
| [2. Secure storage account](lab-02-storage.md) | Storage | A few small files |
| [3. Hub and spoke network](lab-03-network.md) | Networking | One private DNS zone |
| [4. Linux VM and network checks](lab-04-virtual-machine.md) | Compute, networking | A small VM, disk and public IP |
| [5. Containers](lab-05-containers.md) | Compute | One small container |
| [6. Alerts and VM backup](lab-06-monitor-and-backup.md) | Monitoring and backup | Backup of the VM from lab 4 |

Do lab 4 and lab 6 on the same day, because lab 6 uses the VM from lab 4.

## Before you start

1. Get a subscription. The [Azure free account](https://azure.microsoft.com/en-us/pricing/purchase-options/azure-account) has credit for new users. Use a test subscription, never a production one.
2. Open [Azure Cloud Shell](https://learn.microsoft.com/en-us/azure/cloud-shell/overview) with Bash, or [install Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli). The commands use Bash syntax.
3. Sign in and check the subscription. Azure CLI asks for MFA when you create or change resources.

   ```bash
   az login
   az account show --output table
   ```

4. Get the files:

   ```bash
   git clone https://github.com/TheDevOpsHub/AZ-104.git
   cd AZ-104/labs
   ```

5. Create a [budget with an email alert](https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets). It is also an exam skill. Remember: a budget warns you, but it does not stop spending.

## Rules for low cost

- Finish the **Clean up** part on the same day. Each lab uses its own resource group, so cleanup is easy.
- Prices change and depend on the region. Check the [pricing calculator](https://azure.microsoft.com/en-us/pricing/calculator/) first.
- The labs use `eastus`. If a VM size is not available there, choose another region.
- To see what is left, run `az group list --query "[?starts_with(name, 'rg-az104')].name" --output table`.
