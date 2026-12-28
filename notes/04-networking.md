# 4. Implement and manage virtual networking (15-20%)

Previous: [Compute](03-compute.md) · [Back to the guide](../README.md) · Next: [Monitoring and backup](05-monitor-and-backup.md)

## Key ideas

- Azure reserves **five** IP addresses in every subnet: the first four and the last one. A /29 has 8 addresses, so you can use 3. /29 is the smallest IPv4 subnet.
- **Peering is not transitive.** If A is peered with B, and B with C, A cannot reach C.
- Peered networks cannot have overlapping address ranges.
- New virtual networks move to **private subnets**. Plan outbound access: NAT Gateway, a public IP on the VM, or load balancer outbound rules.

## NSG, Azure Firewall or route table

| | NSG | Azure Firewall | Route table (UDR) |
| --- | --- | --- | --- |
| Question it answers | Is this traffic allowed? | Is this traffic allowed, for the whole network? | Where does this traffic go next? |
| Works on | Subnet or network interface | A central service in its own subnet | Subnet |
| Filters by | IP, port, protocol, service tag, ASG | Also by FQDN and threat intelligence | Does not filter. Next hop **None** drops traffic |

They work together. A route table can send traffic to the firewall, and NSGs protect each subnet.

## NSG rules

- Priority is 100-4096. The **lowest number wins**, and processing stops at the first match.
- Inbound: subnet NSG first, then network interface NSG. Outbound: the opposite order. **Both must allow** the traffic.
- Default rules allow traffic inside the virtual network, from the load balancer, and out to the internet. All other inbound traffic is denied. You cannot delete the default rules, but you can override them.
- NSGs are stateful: you do not need a rule for the reply. A new rule affects only new connections.
- An **application security group** (ASG) is a name for a group of VMs. Use it in rules in place of IP addresses. All its network interfaces must be in the same virtual network.

Source: [NSG overview](https://learn.microsoft.com/en-us/azure/virtual-network/network-security-groups-overview)

## How Azure picks a route

1. The **longest prefix** wins. `10.0.1.0/24` beats `10.0.0.0/16`.
2. If the prefix is the same: user-defined route, then BGP route, then system route.

Next hop types for your own routes: virtual appliance, virtual network gateway, virtual network, internet, none. For a virtual appliance VM, enable **IP forwarding** on its network interface.

Source: [Traffic routing](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-networks-udr-overview)

## Service endpoint or private endpoint

| | Service endpoint | Private endpoint |
| --- | --- | --- |
| What it is | A subnet setting | A network interface with a private IP in your subnet |
| The service is reached on | Its public endpoint | A private IP address |
| Works from on-premises | No | Yes, with VPN or ExpressRoute |
| Works from peered networks | You enable it subnet by subnet | Yes |
| DNS change needed | No | Yes, for example `privatelink.blob.core.windows.net` |
| Microsoft recommends | - | Yes |

Sources: [Service endpoints](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-network-service-endpoints-overview), [private endpoints](https://learn.microsoft.com/en-us/azure/private-link/private-endpoint-overview)

## Load balancing services

| Service | Traffic | Scope |
| --- | --- | --- |
| Load Balancer | Not HTTP(S): TCP, UDP | Regional or global |
| Application Gateway | HTTP(S), also TCP and TLS | Regional |
| Front Door | HTTP(S) | Global |
| Traffic Manager | Not HTTP(S). Works with DNS | Global |

**Load Balancer troubleshooting list**

1. Is the health probe up? For an HTTP probe only status 200 is healthy.
2. Does the NSG allow the traffic? Standard Load Balancer is closed until an NSG allows it.
3. Does the app listen on the backend port?
4. Is the public IP Standard? It must match the load balancer SKU.

Source: [Load balancing options](https://learn.microsoft.com/en-us/azure/architecture/guide/technology-choices/load-balancing-overview)

## Azure Bastion SKUs

| | Developer | Basic | Standard | Premium |
| --- | --- | --- | --- | --- |
| Price | Free | Paid | Paid | Paid |
| Needs `AzureBastionSubnet` (/26 or larger) | No | Yes | Yes | Yes |
| Reaches peered networks | No | Yes | Yes | Yes |
| Native client, shareable link | No | No | Yes | Yes |
| Session recording | No | No | No | Yes |

Source: [Bastion SKUs](https://learn.microsoft.com/en-us/azure/bastion/bastion-sku-comparison)

## DNS

- A private DNS zone works only for virtual networks that are **linked** to it. Peering alone is not enough, and peering is not required.
- **Auto-registration** creates records for VMs. A virtual network can have it with only one private zone.
- You cannot create a CNAME at the zone apex (`contoso.com`). Use an A record or an alias record.

Source: [Private DNS](https://learn.microsoft.com/en-us/azure/dns/private-dns-overview)

## Common traps

- A Standard public IP is **closed** by default. You need an NSG rule.
- Do not disable route propagation on `GatewaySubnet`.
- After you change the address space of a peered network, **sync** the peering.
- Gateway transit lets a spoke use the hub's gateway. Set it on both sides of the peering.
- You cannot create new NSG flow logs. Use virtual network flow logs.

## Commands

```bash
# What rules really apply to this network interface? (the VM must run)
az network nic list-effective-nsg --resource-group rg-demo --name nic1

# What routes really apply?
az network nic show-effective-route-table --resource-group rg-demo --name nic1 --output table

# Is one packet allowed, and by which rule?
az network watcher test-ip-flow \
  --resource-group rg-demo --vm vm1 --direction Inbound --protocol TCP \
  --local 10.0.1.4:22 --remote 203.0.113.10:60000

# Make a subnet private
az network vnet subnet update --resource-group rg-demo --vnet-name vnet1 \
  --name app --default-outbound false
```

Practise: [Lab 3](../labs/lab-03-network.md), [Lab 4](../labs/lab-04-virtual-machine.md) · [Questions](../practice-questions.md#4-networking)
