# 2. Implement and manage storage (15-20%)

Previous: [Identity and governance](01-identity-and-governance.md) · [Back to the guide](../README.md) · Next: [Compute](03-compute.md)

## Key ideas

- Use **general-purpose v2** for most cases. Premium accounts use SSDs and hold only one kind of data: block blobs, file shares or page blobs.
- All services in one account share the same redundancy setting.
- Azure Storage always encrypts data at rest. You cannot turn it off. You can only choose who manages the key: Microsoft or you.
- Creating a storage account does **not** give you access to its data through Entra ID. Assign a data role first.

## Redundancy

| Option | Copies in the primary region | Second region | Read from the second region | Archive tier |
| --- | --- | --- | --- | --- |
| LRS | One datacenter | No | No | Yes |
| ZRS | Three or more zones | No | No | No |
| GRS | Like LRS | Yes, LRS | Only after failover | Yes |
| RA-GRS | Like LRS | Yes, LRS | Yes, always | Yes |
| GZRS | Like ZRS | Yes, LRS | Only after failover | No |
| RA-GZRS | Like ZRS | Yes, LRS | Yes, always | No |

- Copying inside the primary region is synchronous. Copying to the second region is asynchronous, so a disaster can lose the last writes.
- Azure picks the second region. You cannot change it.
- The read endpoint of the second region is `<account>-secondary.blob.core.windows.net`.
- Azure Files does not support RA-GRS or RA-GZRS.

Source: [Storage redundancy](https://learn.microsoft.com/en-us/azure/storage/common/storage-redundancy)

## Blob access tiers

| Tier | Online | Minimum days | Good for |
| --- | --- | --- | --- |
| Hot | Yes | - | Data you use often |
| Cool | Yes | 30 | Data you use sometimes |
| Cold | Yes | 90 | Data you use rarely, but need fast |
| Archive | **No** | 180 | Long-term data. Can take up to 15 hours to bring back |
| Smart | Yes | - | Unknown usage. Moves blobs between hot, cool and cold. Needs a zone-redundant account |

- Deleting or moving a blob before the minimum days costs an early deletion fee.
- Archive cannot be the default tier of an account. You set it on single blobs.
- Tiers work only for block blobs.

Source: [Access tiers](https://learn.microsoft.com/en-us/azure/storage/blobs/access-tiers-overview)

## Ways to give access

| Method | Signed with | Can you use a stored access policy? | Use it when |
| --- | --- | --- | --- |
| Entra ID + data role | Entra ID | - | Users and apps in your tenant. Best default |
| User delegation SAS | Entra ID | No | You need a short link without the account key |
| Service SAS | Account key | **Yes** | One service. You want to change or cancel it later |
| Account SAS | Account key | No | Several services, or service-level operations |
| Access key | - | - | Full access to everything. Avoid it |

- To cancel a service SAS early, change or delete its **stored access policy**.
- Regenerating a key also cancels every service SAS and account SAS that was signed with it. A user delegation SAS keeps working.
- There are two keys, so you can rotate one while apps use the other.

Source: [SAS overview](https://learn.microsoft.com/en-us/azure/storage/common/storage-sas-overview)

## Data protection features

| Feature | Protects from | Remember |
| --- | --- | --- |
| Blob soft delete | Deleted or overwritten blobs | 1-365 days |
| Container soft delete | Deleted containers | Separate setting from blob soft delete |
| Versioning | Overwrites. Keeps old versions | Every write makes a new version, so cost can grow |
| File share soft delete | Deleted **shares** | On by default for new accounts, 7 days |
| File share snapshots | Deleted or changed **files** | Share soft delete does not restore single files |

## Azure Files with identities

An account can use only **one** identity source for SMB:

1. On-premises Active Directory Domain Services
2. Microsoft Entra Domain Services
3. Microsoft Entra Kerberos (hybrid or cloud-only identities)

A user needs **both** a share-level permission (an Azure role) **and** a file or folder permission.

Source: [Identity-based access for Azure Files](https://learn.microsoft.com/en-us/azure/storage/files/storage-files-active-directory-overview)

## Common traps

- **Redundancy is not a backup.** A delete is copied to all replicas.
- **Object replication** needs versioning on both accounts and change feed on the source. It works only for block blobs.
- **Lifecycle rules** cannot bring a blob back from archive. New rules can take up to 24 hours to start.
- When you add storage **firewall** rules, all other public traffic is denied. This can include your own computer.
- To move from ZRS to archive, you cannot. Archive needs LRS, GRS or RA-GRS.
- GPv1 accounts retired in October 2026.

## Commands

```bash
# Upload with your Entra identity, not the account key
az storage blob upload \
  --account-name "<account>" --container-name docs \
  --name report.txt --file report.txt --auth-mode login

# Change the tier of one blob
az storage blob set-tier \
  --account-name "<account>" --container-name docs \
  --name report.txt --tier Cool --auth-mode login

# Sync a folder with AzCopy (sign in first with: azcopy login)
azcopy sync "./site" "https://<account>.blob.core.windows.net/docs" --recursive
```

A lifecycle rule in Bicep is in [labs/bicep/storage.bicep](../labs/bicep/storage.bicep).

Practise: [Lab 2](../labs/lab-02-storage.md) · [Questions](../practice-questions.md#2-storage)
