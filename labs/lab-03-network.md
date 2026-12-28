# Lab 3: Hub and spoke network

**Goal:** deploy two peered networks and understand the NSG, the route table and the private DNS zone.

**Cost:** low. You pay for one private DNS zone. There is no VM, firewall or gateway.

Commands were checked for syntax, not deployed. See the [lab guide](README.md).

```mermaid
flowchart LR
  subgraph hub["vnet-hub 10.0.0.0/16"]
    shared["shared 10.0.1.0/24"]
  end
  subgraph spoke["vnet-spoke 10.1.0.0/16"]
    app["app 10.1.1.0/24<br/>NSG + route table"]
  end
  hub <-->|peering| spoke
  zone["Private DNS zone<br/>lab.internal"] --- spoke
```

## 1. Deploy

Read [bicep/network.bicep](bicep/network.bicep) first.

```bash
RG=rg-az104-lab3
az group create --name $RG --location eastus
az deployment group create --resource-group $RG --name network --template-file bicep/network.bicep
```

## 2. Check the peering

```bash
az network vnet peering list --resource-group $RG --vnet-name vnet-hub \
  --query "[].{name:name, state:peeringState}" --output table
```

**Expected result:** the state is `Connected`. If only one direction exists, the state is `Initiated`.

## 3. Read the NSG rules

```bash
az network nsg rule list --resource-group $RG --nsg-name nsg-app --include-default \
  --query "sort_by([].{priority:priority, name:name, access:access, direction:direction}, &priority)" \
  --output table
```

Find the default rule `AllowVnetInBound`. The lab adds `deny-others-to-db` because of this rule.

## 4. Read the routes

```bash
az network route-table route list --resource-group $RG --route-table-name rt-spoke --output table
```

The route sends internet traffic to `10.0.1.4`. In this lab nothing exists there, so a VM in this subnet would lose its internet access. In a real network, a firewall has this address.

## 5. Add a DNS record

```bash
az network private-dns record-set a add-record --resource-group $RG \
  --zone-name lab.internal --record-set-name db --ipv4-address 10.1.1.10

az network private-dns link vnet list --resource-group $RG --zone-name lab.internal \
  --query "[].{name:name, autoRegistration:registrationEnabled}" --output table
```

## 6. Change the Bicep file

Try these changes yourself. Run `what-if` before each deployment.

1. Add a third network `vnet-spoke2` with `10.2.0.0/16` and peer it with the hub.
2. Link `vnet-hub` to the DNS zone, with auto-registration off.
3. Add a rule that allows HTTPS from the internet to `asg-web`.

## Check yourself

- After change 1, can `vnet-spoke` reach `vnet-spoke2`?
- Can a VM in `vnet-hub` find `db.lab.internal` before change 2?
- How many VMs fit in the subnet `10.1.1.0/24`?

<details>
<summary>Answers</summary>

- No. Peering is not transitive. You need a direct peering, or a firewall in the hub with routes.
- No. The zone is linked only to `vnet-spoke`. Peering does not share private DNS zones.
- 251 addresses: 256 minus the five that Azure reserves.

</details>

## Clean up

```bash
az group delete --name $RG --yes
```
