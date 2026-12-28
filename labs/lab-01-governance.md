# Lab 1: Tags, policy, locks and roles

**Goal:** control what people can create, stop accidental deletes, and give access with the least permissions.

**Cost:** none. This lab creates no paid resources. **You need:** the Owner role on the subscription.

Commands were checked for syntax, not deployed. See the [lab guide](README.md).

## 1. Create a resource group with tags

```bash
RG=rg-az104-lab1
LOCATION=eastus

az group create --name $RG --location $LOCATION --tags env=lab owner=me
RG_ID=$(az group show --name $RG --query id --output tsv)
```

## 2. Allow only two regions

This uses the built-in policy **Allowed locations**.

```bash
az policy assignment create \
  --name allowed-locations \
  --display-name "Allowed locations for lab 1" \
  --policy e56962a6-4747-49cd-b67b-bf8b01975c4c \
  --scope "$RG_ID" \
  --params '{"listOfAllowedLocations": {"value": ["eastus", "westeurope"]}}'
```

Wait some minutes, because a new assignment does not work immediately. Then try a region that is not allowed:

```bash
az network vnet create --resource-group $RG --name vnet-test --location westus
```

**Expected result:** an error with the code `RequestDisallowedByPolicy`. You are Owner, but the policy still blocks you.

## 3. Stop accidental deletes

```bash
az lock create --name no-delete --lock-type CanNotDelete --resource-group $RG
az network vnet create --resource-group $RG --name vnet-ok --location eastus
az network vnet delete --resource-group $RG --name vnet-ok
```

**Expected result:** the create works, and the delete fails. The network inherits the lock from the resource group.

## 4. Give the Reader role

This example uses a managed identity, so you do not need a second user.

```bash
az identity create --resource-group $RG --name id-reader --location eastus
PRINCIPAL_ID=$(az identity show --resource-group $RG --name id-reader --query principalId --output tsv)

az role assignment create \
  --assignee-object-id "$PRINCIPAL_ID" \
  --assignee-principal-type ServicePrincipal \
  --role Reader \
  --scope "$RG_ID"

az role assignment list --resource-group $RG --include-inherited --output table
```

## Check yourself

- Does `vnet-ok` have the tag `env=lab`? Run `az network vnet show --resource-group $RG --name vnet-ok --query tags`. Why is it empty?
- Which role lets a person assign roles, but not create a VM?
- What would a `ReadOnly` lock change in step 3?

<details>
<summary>Answers</summary>

- Tags are not inherited from the resource group. You need a policy with the `modify` effect to copy them.
- User Access Administrator, or Role Based Access Control Administrator.
- The create would also fail, because you could only read.

</details>

## Clean up

Remove the lock first. Otherwise you cannot delete the group.

```bash
az lock delete --name no-delete --resource-group $RG
az policy assignment delete --name allowed-locations --scope "$RG_ID"
az group delete --name $RG --yes
```
