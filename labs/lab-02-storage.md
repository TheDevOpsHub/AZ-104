# Lab 2: Secure storage account

**Goal:** deploy a storage account with Bicep, use it without account keys, and get a deleted file back.

**Cost:** very low. You store a few small files in a locally redundant account.

Commands were checked for syntax, not deployed. See the [lab guide](README.md).

## 1. Deploy the account

Read [bicep/storage.bicep](bicep/storage.bicep) first. Find the redundancy, the soft delete days and the lifecycle rule.

```bash
RG=rg-az104-lab2
az group create --name $RG --location eastus

# See what will change, then deploy
az deployment group what-if --resource-group $RG --template-file bicep/storage.bicep
az deployment group create --resource-group $RG --name storage --template-file bicep/storage.bicep

ACCOUNT=$(az deployment group show --resource-group $RG --name storage \
  --query properties.outputs.accountName.value --output tsv)
```

## 2. Give yourself access to the data

Owner can manage the account, but cannot read the blobs with Entra ID. You need a data role.

```bash
USER_ID=$(az ad signed-in-user show --query id --output tsv)
ACCOUNT_ID=$(az storage account show --resource-group $RG --name $ACCOUNT --query id --output tsv)

az role assignment create \
  --assignee-object-id "$USER_ID" \
  --assignee-principal-type User \
  --role "Storage Blob Data Contributor" \
  --scope "$ACCOUNT_ID"
```

A new role assignment can need some minutes. If step 3 says that you have no permission, wait and try again.

## 3. Upload a file and change its tier

```bash
echo "version 1" > report.txt
az storage blob upload --account-name $ACCOUNT --container-name docs \
  --name report.txt --file report.txt --auth-mode login

az storage blob set-tier --account-name $ACCOUNT --container-name docs \
  --name report.txt --tier Cool --auth-mode login

az storage blob show --account-name $ACCOUNT --container-name docs \
  --name report.txt --auth-mode login --query properties.blobTier
```

## 4. Create a user delegation SAS

This link works for one hour and allows only reading. It is signed with your Entra ID, not with an account key.

```bash
EXPIRY=$(date -u -d "+1 hour" '+%Y-%m-%dT%H:%MZ')
URL=$(az storage blob generate-sas --account-name $ACCOUNT --container-name docs \
  --name report.txt --permissions r --expiry $EXPIRY \
  --auth-mode login --as-user --https-only --full-uri --output tsv)

curl "$URL"
```

**Expected result:** `version 1`. On macOS, use `date -u -v+1H '+%Y-%m-%dT%H:%MZ'` for the time.

## 5. Delete and restore

```bash
az storage blob delete --account-name $ACCOUNT --container-name docs \
  --name report.txt --auth-mode login

# The file is gone from the normal list, but its versions are still there
az storage blob list --account-name $ACCOUNT --container-name docs \
  --include v --auth-mode login \
  --query "[].{name:name, version:versionId, current:isCurrentVersion}" --output table
```

Versioning is on, so the delete made the current version a previous version. Copy a version over the blob to restore it:

```bash
VERSION="<version-id-from-the-list>"
az storage blob copy start --account-name $ACCOUNT --auth-mode login \
  --destination-container docs --destination-blob report.txt \
  --source-uri "https://$ACCOUNT.blob.core.windows.net/docs/report.txt?versionId=$VERSION"
```

You can also do this in the portal: open the blob, select **Versions**, then **Make current version**.

## Check yourself

- Why does `az storage blob list --auth-mode key` fail for this account?
- Can you cancel the SAS from step 4 with a stored access policy?
- After how many days does the lifecycle rule archive a file in `docs/logs/`?

<details>
<summary>Answers</summary>

- The Bicep file sets `allowSharedKeyAccess: false`, so the account refuses its keys.
- No. Stored access policies work only with a service SAS.
- After more than 90 days without a change.

</details>

## Clean up

```bash
az group delete --name $RG --yes
rm report.txt
```
