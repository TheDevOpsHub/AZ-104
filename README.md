# AZ-104 study guide: Microsoft Azure Administrator

Notes, small labs and practice questions for exam AZ-104, plus a short list of good resources.

Everything here follows the exam outline of **April 17, 2026**. All facts and links were **checked on 2026-12-28**.

**Contents:** [The exam](#the-exam-today) · [Study plan](#study-plan) · [Skills and docs](#skills-and-where-to-learn-them) · [What changed](#what-changed-recently) · [Notes](#notes) · [Labs](#labs) · [Practice questions](practice-questions.md) · [Resources](#resources)

## The exam today

| Item | Value | Source |
| --- | --- | --- |
| Certification | Microsoft Certified: Azure Administrator Associate | [Certification page][cert] |
| Skills measured as of | April 17, 2026 | [Study guide][guide] |
| Time | 100 minutes | [Certification page][cert] |
| Number of questions | Most Microsoft exams have 40-60. The number can change | [Exam duration][duration] |
| Passing score | 700 | [Study guide][guide] |
| Question types | Proctored exam. It may have interactive parts | [Certification page][cert] |
| Microsoft Learn during the exam | Allowed for associate exams, but the clock does not stop. Q&A, practice assessments and your profile are blocked | [Exam experience][duration] |
| Languages | English, Chinese (Simplified and Traditional), Korean, Japanese, French, Spanish, German, Portuguese (Brazil), Italian | [Certification page][cert] |
| Price | Depends on the country or region where you take the exam | [Certification page][cert] |
| Retake | Wait 24 hours after the first try, then 14 days between tries. Maximum 5 tries in 12 months | [Retake policy][retake] |
| Renewal | Every 12 months. Free, online, open book. You can renew in the last 6 months before it expires | [Renewal][renew] |
| Retirement | AZ-104 is not on the list of exams that retire in the next 12 months | [Retirement list][retired] |

The English exam is updated first. Other languages follow about eight weeks later. If the exam is not available in your language, you can ask for 30 extra minutes ([study guide][guide]).

### Exam domains

| Domain | Weight | Notes |
| --- | --- | --- |
| Manage Azure identities and governance | 20-25% | [Notes](notes/01-identity-and-governance.md) |
| Implement and manage storage | 15-20% | [Notes](notes/02-storage.md) |
| Deploy and manage Azure compute resources | 20-25% | [Notes](notes/03-compute.md) |
| Implement and manage virtual networking | 15-20% | [Notes](notes/04-networking.md) |
| Monitor and maintain Azure resources | 10-15% | [Notes](notes/05-monitor-and-backup.md) |

## Study plan

This is a suggestion for about 8 hours per week. Go faster if you already work with Azure. The time follows the exam weights, with extra time for networking because many topics depend on it.

| Week | Focus | Do this |
| --- | --- | --- |
| 1 | Identity and governance | Read notes 1. Do [lab 1](labs/lab-01-governance.md) |
| 2 | Storage | Read notes 2. Do [lab 2](labs/lab-02-storage.md) |
| 3 | Virtual networks | Read notes 4. Do [lab 3](labs/lab-03-network.md) |
| 4 | Virtual machines and Bicep | Read notes 3. Do [lab 4](labs/lab-04-virtual-machine.md) |
| 5 | Containers and App Service | Do [lab 5](labs/lab-05-containers.md) and official labs 09a, 09b, 09c |
| 6 | Load balancing, DNS, private access | Do official labs 05 and 06. Repeat the tables in notes 4 |
| 7 | Monitoring and backup | Read notes 5. Do [lab 6](labs/lab-06-monitor-and-backup.md) |
| 8 | Review | Take the official practice assessment, fix weak topics, watch the study cram |

Tips:

- Do the labs by hand. Reading alone is not enough for this exam.
- Learn both the portal and the command line. The exam expects experience with PowerShell, Azure CLI, the portal, and ARM templates or Bicep.
- Try the free [exam sandbox](https://aka.ms/examdemo) once, so the screen is not new on exam day.
- Practise finding answers in Microsoft Learn quickly. Use it in the exam only for a few questions.

## Skills and where to learn them

Each domain has one free Microsoft Learn path. Start with the [prerequisites path](https://learn.microsoft.com/en-us/training/paths/az-104-administrator-prerequisites/) if you are new to Azure.

### 1. Identity and governance (20-25%)

Learning path: [Manage identities and governance in Azure](https://learn.microsoft.com/en-us/training/paths/az-104-manage-identities-governance/)

- **Users and groups:** [groups](https://learn.microsoft.com/en-us/entra/fundamentals/concept-learn-about-groups), [licenses](https://learn.microsoft.com/en-us/entra/fundamentals/licensing), [external users](https://learn.microsoft.com/en-us/entra/external-id/what-is-b2b), [self-service password reset](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-sspr-howitworks)
- **Access:** [Azure RBAC](https://learn.microsoft.com/en-us/azure/role-based-access-control/overview), [scopes](https://learn.microsoft.com/en-us/azure/role-based-access-control/scope-overview), [Azure roles and Entra roles](https://learn.microsoft.com/en-us/azure/role-based-access-control/rbac-and-directory-admin-roles)
- **Governance:** [Azure Policy](https://learn.microsoft.com/en-us/azure/governance/policy/overview), [locks](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/lock-resources), [tags](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/tag-resources), [management groups](https://learn.microsoft.com/en-us/azure/governance/management-groups/overview), [moving resources](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/move-resource-group-and-subscription)
- **Cost:** [budgets](https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets), [cost alerts](https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/cost-mgt-alerts-monitor-usage-spending), [Azure Advisor](https://learn.microsoft.com/en-us/azure/advisor/advisor-overview)

### 2. Storage (15-20%)

Learning path: [Implement and manage storage in Azure](https://learn.microsoft.com/en-us/training/paths/az-104-manage-storage/)

- **Access:** [firewall and virtual networks](https://learn.microsoft.com/en-us/azure/storage/common/storage-network-security), [SAS and stored access policies](https://learn.microsoft.com/en-us/azure/storage/common/storage-sas-overview), [access keys](https://learn.microsoft.com/en-us/azure/storage/common/storage-account-keys-manage), [identity-based access for Azure Files](https://learn.microsoft.com/en-us/azure/storage/files/storage-files-active-directory-overview)
- **Accounts:** [account types](https://learn.microsoft.com/en-us/azure/storage/common/storage-account-overview), [redundancy](https://learn.microsoft.com/en-us/azure/storage/common/storage-redundancy), [object replication](https://learn.microsoft.com/en-us/azure/storage/blobs/object-replication-overview), [encryption](https://learn.microsoft.com/en-us/azure/storage/common/storage-service-encryption)
- **Tools:** [AzCopy](https://learn.microsoft.com/en-us/azure/storage/common/storage-use-azcopy-v10), [Storage Explorer](https://learn.microsoft.com/en-us/azure/storage/storage-explorer/vs-azure-tools-storage-manage-with-storage-explorer)
- **Blobs and files:** [access tiers](https://learn.microsoft.com/en-us/azure/storage/blobs/access-tiers-overview), [lifecycle rules](https://learn.microsoft.com/en-us/azure/storage/blobs/lifecycle-management-overview), [blob soft delete](https://learn.microsoft.com/en-us/azure/storage/blobs/soft-delete-blob-overview), [versioning](https://learn.microsoft.com/en-us/azure/storage/blobs/versioning-overview), [file share soft delete](https://learn.microsoft.com/en-us/azure/storage/files/storage-files-prevent-file-share-deletion)

### 3. Compute (20-25%)

Learning path: [Deploy and manage Azure compute resources](https://learn.microsoft.com/en-us/training/paths/az-104-manage-compute-resources/)

- **Templates:** [Fundamentals of Bicep](https://learn.microsoft.com/en-us/training/paths/fundamentals-bicep/), [deploy with Azure CLI](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/deploy-cli), [what-if](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/deploy-what-if), [export a template](https://learn.microsoft.com/en-us/azure/azure-resource-manager/templates/export-template-portal), [decompile JSON to Bicep](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/decompile)
- **Virtual machines:** [availability options](https://learn.microsoft.com/en-us/azure/virtual-machines/availability), [resize](https://learn.microsoft.com/en-us/azure/virtual-machines/sizes/resize-vm), [disk types](https://learn.microsoft.com/en-us/azure/virtual-machines/disks-types), [disk encryption](https://learn.microsoft.com/en-us/azure/virtual-machines/disk-encryption-overview), [scale sets](https://learn.microsoft.com/en-us/azure/virtual-machine-scale-sets/overview)
- **Containers:** [Container Registry](https://learn.microsoft.com/en-us/azure/container-registry/container-registry-skus), [Container Instances](https://learn.microsoft.com/en-us/azure/container-instances/container-instances-overview), [Container Apps scaling](https://learn.microsoft.com/en-us/azure/container-apps/scale-app)
- **App Service:** [plans](https://learn.microsoft.com/en-us/azure/app-service/overview-hosting-plans), [scaling](https://learn.microsoft.com/en-us/azure/app-service/manage-automatic-scaling), [custom domain](https://learn.microsoft.com/en-us/azure/app-service/app-service-web-tutorial-custom-domain), [certificates](https://learn.microsoft.com/en-us/azure/app-service/configure-ssl-certificate), [backup](https://learn.microsoft.com/en-us/azure/app-service/manage-backup), [networking](https://learn.microsoft.com/en-us/azure/app-service/networking-features), [deployment slots](https://learn.microsoft.com/en-us/azure/app-service/deploy-staging-slots)

### 4. Networking (15-20%)

Learning path: [Configure and manage virtual networks](https://learn.microsoft.com/en-us/training/paths/az-104-manage-virtual-networks/)

- **Virtual networks:** [FAQ with the address rules](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-networks-faq), [peering](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-network-peering-overview), [public IP addresses](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/public-ip-addresses), [routes](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-networks-udr-overview), [outbound access](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access)
- **Secure access:** [NSG](https://learn.microsoft.com/en-us/azure/virtual-network/network-security-groups-overview), [application security groups](https://learn.microsoft.com/en-us/azure/virtual-network/application-security-groups), [Bastion](https://learn.microsoft.com/en-us/azure/bastion/bastion-overview), [service endpoints](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-network-service-endpoints-overview), [private endpoints](https://learn.microsoft.com/en-us/azure/private-link/private-endpoint-overview)
- **DNS and load balancing:** [DNS zones and records](https://learn.microsoft.com/en-us/azure/dns/dns-zones-records), [private DNS](https://learn.microsoft.com/en-us/azure/dns/private-dns-overview), [Load Balancer](https://learn.microsoft.com/en-us/azure/load-balancer/load-balancer-overview), [Load Balancer troubleshooting](https://learn.microsoft.com/en-us/troubleshoot/azure/load-balancer/troubleshoot-common-problems/load-balancer-troubleshoot)

### 5. Monitoring and backup (10-15%)

Learning path: [Monitor and back up Azure resources](https://learn.microsoft.com/en-us/training/paths/az-104-monitor-backup-resources/)

- **Azure Monitor:** [overview](https://learn.microsoft.com/en-us/azure/azure-monitor/fundamentals/overview), [metrics](https://learn.microsoft.com/en-us/azure/azure-monitor/metrics/data-platform-metrics), [diagnostic settings](https://learn.microsoft.com/en-us/azure/azure-monitor/data-collection/diagnostic-settings), [log queries](https://learn.microsoft.com/en-us/azure/azure-monitor/logs/get-started-queries), [insights](https://learn.microsoft.com/en-us/azure/azure-monitor/visualize/insights-overview)
- **Alerts:** [alert types](https://learn.microsoft.com/en-us/azure/azure-monitor/alerts/alerts-types), [action groups](https://learn.microsoft.com/en-us/azure/azure-monitor/alerts/action-groups), [alert processing rules](https://learn.microsoft.com/en-us/azure/azure-monitor/alerts/alerts-processing-rules)
- **Network Watcher:** [overview](https://learn.microsoft.com/en-us/azure/network-watcher/network-watcher-overview), [Connection monitor](https://learn.microsoft.com/en-us/azure/network-watcher/connection-monitor-overview)
- **Backup:** [Recovery Services vault](https://learn.microsoft.com/en-us/azure/backup/backup-azure-recovery-services-vault-overview), [Backup vault](https://learn.microsoft.com/en-us/azure/backup/backup-vault-overview), [VM backup](https://learn.microsoft.com/en-us/azure/backup/backup-azure-vms-introduction), [restore a VM](https://learn.microsoft.com/en-us/azure/backup/backup-azure-arm-restore-vms), [reports](https://learn.microsoft.com/en-us/azure/backup/configure-reports)
- **Site Recovery:** [overview](https://learn.microsoft.com/en-us/azure/site-recovery/site-recovery-overview), [failover](https://learn.microsoft.com/en-us/azure/site-recovery/site-recovery-failover)

## What changed recently

**In the exam.** The outline of April 17, 2026 kept the same five domains. Microsoft marks the changes in storage, virtual machines, containers, virtual networks and monitoring as "minor". The change log is at the end of the [study guide][guide].

**In Azure.** Many old courses still teach things that are retired. Learn the right side of this table.

| Old material says | Learn this now |
| --- | --- |
| Azure Active Directory | Microsoft Entra ID |
| Basic public IP and Basic Load Balancer | Standard SKU |
| New VMs reach the internet by default | Private subnets, with an explicit outbound method such as NAT Gateway |
| Azure Disk Encryption | Encryption at host |
| Log Analytics agent (MMA) | Azure Monitor Agent with data collection rules |
| NSG flow logs | Virtual network flow logs |
| Azure Blueprints | Deployment stacks and template specs |
| You can turn off soft delete to remove a vault | Soft delete is always on in public regions |

Dates, sources and more changes: **[Azure changes and retirements](notes/azure-changes-and-retirements.md)**.

## Notes

1. [Identity and governance](notes/01-identity-and-governance.md)
2. [Storage](notes/02-storage.md)
3. [Compute](notes/03-compute.md)
4. [Networking](notes/04-networking.md)
5. [Monitoring and backup](notes/05-monitor-and-backup.md)
6. [Azure changes and retirements](notes/azure-changes-and-retirements.md)

Then test yourself with the [practice questions](practice-questions.md). They are original, with explained answers.

## Labs

Six small labs for a free or low-cost subscription. Each lab has a goal, a cost note and cleanup steps. Read the [lab guide](labs/README.md) first.

> The commands were checked against the Azure CLI help, and the Bicep names against the template reference. The labs were **not deployed** to a real subscription. Always review a command before you run it.

For more practice, do the [official labs](#labs-and-practice-environments) below.

## Resources

### Official

- Certification exam preparation by Azure: [certification page][cert]
- [Study guide for Exam AZ-104][guide]
- [Course AZ-104T00: Microsoft Azure Administrator](https://learn.microsoft.com/en-us/training/courses/az-104t00)
- [Azure Architecture Center](https://learn.microsoft.com/en-us/azure/architecture/browse/): reference architectures
- [Azure updates](https://azure.microsoft.com/en-us/updates): new features and retirements

### Videos

- [John Savill: AZ-104 Study Playlist](https://youtube.com/playlist?list=PLlVtbbG169nGlGPWs9xaLKT1KfwqREHbs). It now includes his Azure Master Class v3
- [John Savill: AZ-104 Administrator Associate Study Cram v2](https://www.youtube.com/watch?v=0Knf9nub4-k). Good for the last week. Some details are older than the 2026 outline
- [AZ-104 whiteboard](https://github.com/johnthebrit/CertificationMaterials/blob/main/whiteboards/AZ-104-Whiteboard-v2.png) for the study cram
- [Microsoft exam prep session for AZ-104](https://aka.ms/AZ104-ExamPrep): the video linked from the certification page
- [Exam Readiness Zone: AZ-104 prep videos](https://learn.microsoft.com/en-us/shows/exam-readiness-zone/preparing-for-az-104-manage-azure-identities-and-governance-1-of-5): five parts, one per domain

### Labs and practice environments

- [Official AZ-104 labs](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/) and their [GitHub repository](https://github.com/MicrosoftLearning/AZ-104-MicrosoftAzureAdministrator), updated in December 2026

  <details>
  <summary>List of the official labs</summary>

  | Lab | Topic |
  | --- | --- |
  | [01](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_01-Manage_Entra_ID_Identities.html) | Manage Microsoft Entra ID identities |
  | [02a](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_02a_Manage_Subscriptions_and_RBAC_Entra.html) | Manage subscriptions and RBAC |
  | [02b](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_02b-Manage_Governance_via_Azure_Policy.html) | Manage governance with Azure Policy |
  | [03](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_03b-Manage_Azure_Resources_by_Using_ARM_Templates.html) | Manage resources with ARM templates |
  | [04](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_04-Implement_Virtual_Networking.html) | Virtual networking |
  | [05](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_05-Implement_Intersite_Connectivity.html) | Intersite connectivity |
  | [06](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_06-Implement_Network_Traffic_Management.html) | Network traffic management |
  | [07](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_07-Manage_Azure_Storage.html) | Azure Storage |
  | [08](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_08-Manage_Virtual_Machines.html) | Virtual machines |
  | [09a](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_09a-Implement_Web_Apps.html) | Web apps |
  | [09b](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_09b-Implement_Azure_Container_Instances.html) | Azure Container Instances |
  | [09c](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_09c-Implement-Azure-Container-Apps.html) | Azure Container Apps |
  | [10](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_10-Implement_Data_Protection.html) | Data protection |
  | [11](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/Instructions/Labs/LAB_11-Implement_Monitoring.html) | Monitoring |

  </details>

- [Azure Cert Prep: AZ-104](https://azurecertprep.github.io/docs/az-104/overview): free community challenges for the April 2026 outline
- [AZ-104 administrator labs](https://github.com/Jamonygr/az104-azure-administrator-labs): community labs with Azure CLI and Bicep, and original questions
- [Azure Quickstart Templates](https://github.com/Azure/azure-quickstart-templates): many Bicep and ARM examples to read and change
- Practise with an Azure sandbox environment. It deploys real resources, so check the cost first:
  - [Azure Sandbox architecture](https://learn.microsoft.com/en-us/azure/architecture/guide/azure-sandbox/azure-sandbox)
  - [Azure-Samples/azuresandbox](https://github.com/Azure-Samples/azuresandbox)

### Practice exams

- [Official practice assessment for AZ-104](https://aka.ms/AZ104-PA): free, needs a sign-in. This is the new version that Microsoft recommends
- [Practice Assessments for Microsoft Certifications](https://learn.microsoft.com/en-us/credentials/certifications/practice-assessments-for-microsoft-certifications): the older version. Microsoft says it is no longer updated
- [Tutorials Dojo: AZ-104 practice exams](https://tutorialsdojo.com/courses/az-104-microsoft-azure-administrator-practice-exams/)
- ExamTopics - Microsoft AZ-104 Exam: https://www.examtopics.com/exams/microsoft/az-104/

### Reading and community

- [Tutorials Dojo: Azure cheat sheets](https://tutorialsdojo.com/microsoft-azure-cheat-sheets/)
- [Must Learn KQL](https://github.com/rod-trent/MustLearnKQL): learn the log query language step by step
- [Azure Citadel](https://www.azurecitadel.com/): hands-on guides for Azure
- [Azure Weekly](https://azureweekly.info/): a free weekly newsletter with Azure news
- [r/AzureCertification](https://www.reddit.com/r/AzureCertification/): questions, tips and exam experiences

## Contributing

Found an old fact or a dead link? Open an issue or a pull request. Please add the Microsoft page that proves the change. Do not post real exam questions: the [candidate agreement](https://learn.microsoft.com/en-us/credentials/support/certification-exam-candidate-agreement) forbids it.

A workflow checks the links every week and compiles the Bicep files.

This is a community project. It is not an official Microsoft product.

[cert]: https://learn.microsoft.com/en-us/credentials/certifications/azure-administrator/?practice-assessment-type=certification
[guide]: https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-104
[duration]: https://learn.microsoft.com/en-us/credentials/support/exam-duration-exam-experience
[retake]: https://learn.microsoft.com/en-us/credentials/support/retake-policy
[renew]: https://learn.microsoft.com/en-us/credentials/certifications/renew-your-microsoft-certification
[retired]: https://learn.microsoft.com/en-us/credentials/support/retired-certification-exams
