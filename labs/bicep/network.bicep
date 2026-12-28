// Lab 3: hub and spoke networks with peering, NSG, ASGs, a route table and private DNS.

@description('Region for all regional resources.')
param location string = resourceGroup().location

@description('Name of the private DNS zone.')
param privateZoneName string = 'lab.internal'

resource webAsg 'Microsoft.Network/applicationSecurityGroups@2025-05-01' = {
  name: 'asg-web'
  location: location
}

resource dbAsg 'Microsoft.Network/applicationSecurityGroups@2025-05-01' = {
  name: 'asg-db'
  location: location
}

resource appNsg 'Microsoft.Network/networkSecurityGroups@2025-05-01' = {
  name: 'nsg-app'
  location: location
  properties: {
    securityRules: [
      {
        name: 'allow-web-to-db'
        properties: {
          priority: 100
          direction: 'Inbound'
          access: 'Allow'
          protocol: 'Tcp'
          sourceApplicationSecurityGroups: [
            {
              id: webAsg.id
            }
          ]
          sourcePortRange: '*'
          destinationApplicationSecurityGroups: [
            {
              id: dbAsg.id
            }
          ]
          destinationPortRange: '1433'
        }
      }
      {
        // Without this rule, the default rule AllowVnetInBound lets everyone in the network reach the database.
        name: 'deny-others-to-db'
        properties: {
          priority: 200
          direction: 'Inbound'
          access: 'Deny'
          protocol: '*'
          sourceAddressPrefix: '*'
          sourcePortRange: '*'
          destinationApplicationSecurityGroups: [
            {
              id: dbAsg.id
            }
          ]
          destinationPortRange: '*'
        }
      }
    ]
  }
}

resource spokeRoutes 'Microsoft.Network/routeTables@2025-05-01' = {
  name: 'rt-spoke'
  location: location
  properties: {
    disableBgpRoutePropagation: true
    routes: [
      {
        name: 'internet-through-firewall'
        properties: {
          addressPrefix: '0.0.0.0/0'
          nextHopType: 'VirtualAppliance'
          // Example address. This lab does not create a firewall there.
          nextHopIpAddress: '10.0.1.4'
        }
      }
    ]
  }
}

resource hub 'Microsoft.Network/virtualNetworks@2025-05-01' = {
  name: 'vnet-hub'
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.0.0.0/16'
      ]
    }
    subnets: [
      {
        name: 'shared'
        properties: {
          addressPrefix: '10.0.1.0/24'
          defaultOutboundAccess: false
        }
      }
    ]
  }
}

resource spoke 'Microsoft.Network/virtualNetworks@2025-05-01' = {
  name: 'vnet-spoke'
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.1.0.0/16'
      ]
    }
    subnets: [
      {
        name: 'app'
        properties: {
          addressPrefix: '10.1.1.0/24'
          defaultOutboundAccess: false
          networkSecurityGroup: {
            id: appNsg.id
          }
          routeTable: {
            id: spokeRoutes.id
          }
        }
      }
    ]
  }
}

// Peering needs one link in each direction.
resource hubToSpoke 'Microsoft.Network/virtualNetworks/virtualNetworkPeerings@2025-05-01' = {
  parent: hub
  name: 'hub-to-spoke'
  properties: {
    remoteVirtualNetwork: {
      id: spoke.id
    }
    allowVirtualNetworkAccess: true
  }
}

resource spokeToHub 'Microsoft.Network/virtualNetworks/virtualNetworkPeerings@2025-05-01' = {
  parent: spoke
  name: 'spoke-to-hub'
  properties: {
    remoteVirtualNetwork: {
      id: hub.id
    }
    allowVirtualNetworkAccess: true
  }
}

resource zone 'Microsoft.Network/privateDnsZones@2024-06-01' = {
  name: privateZoneName
  location: 'global'
}

resource zoneLink 'Microsoft.Network/privateDnsZones/virtualNetworkLinks@2024-06-01' = {
  parent: zone
  name: 'link-spoke'
  location: 'global'
  properties: {
    registrationEnabled: true
    virtualNetwork: {
      id: spoke.id
    }
  }
}
