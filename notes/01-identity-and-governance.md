# 1. Manage Azure identities and governance (20-25%)

[Back to the guide](../README.md) · Next: [Storage](02-storage.md)

## Key ideas

- **Microsoft Entra ID** stores users, groups and apps. **Azure RBAC** decides what they can do with Azure resources.
- Scopes go from big to small: management group > subscription > resource group > resource. A role given at a parent scope also works on the children.
- Azure RBAC is additive. Your permissions are the sum of all your role assignments. A deny assignment wins over them.
- Management groups can be six levels deep, without the root and the subscription level. Each one has only one parent.
- A budget sends alerts. It does **not** stop resources or spending.

## Entra roles or Azure roles

| | Microsoft Entra roles | Azure roles (RBAC) |
| --- | --- | --- |
| Control access to | Users, groups, domains, licenses | VMs, storage, networks and other Azure resources |
| Scope | Tenant, administrative unit, or one object | Management group, subscription, resource group, resource |
| Examples | Global Administrator, User Administrator, Billing Administrator | Owner, Contributor, Reader, User Access Administrator |

A Global Administrator does not have access to Azure resources by default. They can turn on **Access management for Azure resources**. This gives them User Access Administrator on all subscriptions in the tenant.

Source: [Azure roles and Entra roles](https://learn.microsoft.com/en-us/azure/role-based-access-control/rbac-and-directory-admin-roles)

## Main Azure roles

| Role | Manage resources | Give access to others |
| --- | --- | --- |
| Owner | Yes | Yes |
| Contributor | Yes | No |
| Reader | View only | No |
| User Access Administrator | No | Yes |
| Role Based Access Control Administrator | No | Yes, but only with role assignments |

These roles are mostly for **managing** resources. To read blobs with your Entra account you also need a **data** role, for example Storage Blob Data Reader.

## RBAC, Policy or lock

| Question | Use |
| --- | --- |
| **Who** can do this action? | Azure RBAC |
| **What** settings may a resource have? (region, size, tags) | Azure Policy |
| How do I stop an **accidental** delete or change, even by an Owner? | Resource lock |

- If RBAC allows an action but a Deny policy does not, the action is blocked.
- Lock **CanNotDelete**: you can read and change, but not delete. Lock **ReadOnly**: you can only read.
- Child resources inherit locks. The most restrictive lock wins.
- Locks protect the control plane only. A lock on a storage account does not stop someone from deleting a blob with a data operation.

Sources: [Policy overview](https://learn.microsoft.com/en-us/azure/governance/policy/overview), [locks](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/lock-resources)

## Policy effects to know

| Effect | Result |
| --- | --- |
| `deny` | Blocks the create or update request |
| `audit` | Allows it, and marks the resource as non-compliant |
| `modify` | Changes the request, for example adds a tag |
| `deployIfNotExists` | Deploys something that is missing |

`modify` and `deployIfNotExists` need a managed identity. Existing resources need a **remediation task**. An **initiative** is a group of policies.

## Groups, guests and SSPR

- Dynamic membership groups need Microsoft Entra ID P1. One rule can cover users **or** devices, not both.
- Security groups can hold users, devices and service principals. Microsoft 365 groups can hold only users.
- A license needs a location for the user. Group-based licensing does not support nested groups.
- Guest users (B2B) sign in with their own account. You do not manage their password.
- Self-service password reset (SSPR) can be on for None, Selected or All. For Selected you choose one group, but nested groups work.
- Cloud-only password **reset** is not in Entra ID Free. Writing passwords back to on-premises AD needs P1, P2 or Microsoft 365 Business Premium.
- Administrators always have a stronger SSPR policy: two methods, and no security questions.

Sources: [dynamic groups](https://learn.microsoft.com/en-us/entra/identity/users/groups-create-rule), [group licenses](https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses), [SSPR licenses](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-sspr-licensing), [SSPR policy](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-sspr-policy)

## Common traps

- **Tags are not inherited.** Resources do not get the tags of their resource group. Use Azure Policy to copy them.
- **Moving a resource does not change its region.** It changes only the resource group or subscription.
- **Role assignments do not move** with a resource. Create them again after the move.
- A **ReadOnly lock** on the source or the target blocks a move.
- Both subscriptions must be in the **same tenant** for a move.
- **Contributor cannot assign roles** and cannot create policy assignments.
- Classic administrators (Co-Administrator, Service Administrator) are retired. If you see them, the material is old.

## Commands

```bash
# Give a user the Reader role on one resource group
az role assignment create \
  --assignee "<user-object-id>" \
  --role "Reader" \
  --scope "/subscriptions/<subscription-id>/resourceGroups/rg-demo"

# Show role assignments, including the ones from parent scopes
az role assignment list --resource-group rg-demo --include-inherited --output table

# Stop accidental deletes in a resource group
az lock create --name no-delete --lock-type CanNotDelete --resource-group rg-demo

# Add one tag and keep the other tags
az tag update --resource-id "<resource-id>" --operation Merge --tags env=dev
```

Practise: [Lab 1](../labs/lab-01-governance.md) · [Questions](../practice-questions.md#1-identity-and-governance)
